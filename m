From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild boot` not working in an `lxd` container
Date: Sat, 29 Apr 2023 08:07:54 +0000
Message-ID: <228764.c1528712140@nixpkgs.nixlore.dev>
In-Reply-To: <228764@nixpkgs.nixlore.dev>
References: <228764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228764#issuecomment-1528712140
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I can confirm I'm seeing the same thing.  I followed basically the steps you laid out for testing this.

Before running `sudo nix-channel --update`, I am on `22.11.2939.96e18717904`.

My profiles look like this:
```console
$ ls -l /nix/var/nix/profiles/
...
lrwxrwxrwx 1 root root   14 Apr 22 11:15 system -> system-15-link
lrwxrwxrwx 1 root root   89 Mar  4 15:21 system-14-link -> /nix/store/f2ghbqw7l95m62cm2zaql0zp0srs9j7q-nixos-system-lxc-nixos-22.11.2939.96e18717904
lrwxrwxrwx 1 root root   88 Mar  7 07:36 system-15-link -> /nix/store/n8gm6yvssigrb3apzcv39x6g4ys5ylcp-nixos-system-lxc-nixos-22.11.740.7a6a010c3a1
```
I then run `sudo nix-channel --update`, and I'm now on `22.11.3955.7449971a3ec`.

I then run `sudo nixos-rebuild boot`, and my profiles look like:
```console
$ ls -l /nix/var/nix/profiles/
lrwxrwxrwx 1 root root   14 Apr 29 16:41 system -> system-16-link
lrwxrwxrwx 1 root root   89 Mar  4 15:21 system-14-link -> /nix/store/f2ghbqw7l95m62cm2zaql0zp0srs9j7q-nixos-system-lxc-nixos-22.11.2939.96e18717904
lrwxrwxrwx 1 root root   88 Mar  7 07:36 system-15-link -> /nix/store/n8gm6yvssigrb3apzcv39x6g4ys5ylcp-nixos-system-lxc-nixos-22.11.740.7a6a010c3a1
lrwxrwxrwx 1 root root   89 Apr 29 16:41 system-16-link -> /nix/store/hr85lnf0pmn1i25y29nw0skjcfxhpjnv-nixos-system-lxc-nixos-22.11.3955.7449971a3ec
```
I then run `sudo poweroff` and restart the LXC container.  After logging back in, I can confirm a new profile has been created and it is pointing to the previous profile for some reason:
```console
$ ls -l /nix/var/nix/profiles/
lrwxrwxrwx 1 root root   14 Apr 29 16:56 system -> system-17-link
lrwxrwxrwx 1 root root   89 Mar  4 15:21 system-14-link -> /nix/store/f2ghbqw7l95m62cm2zaql0zp0srs9j7q-nixos-system-lxc-nixos-22.11.2939.96e18717904
lrwxrwxrwx 1 root root   88 Mar  7 07:36 system-15-link -> /nix/store/n8gm6yvssigrb3apzcv39x6g4ys5ylcp-nixos-system-lxc-nixos-22.11.740.7a6a010c3a1
lrwxrwxrwx 1 root root   89 Apr 29 16:41 system-16-link -> /nix/store/hr85lnf0pmn1i25y29nw0skjcfxhpjnv-nixos-system-lxc-nixos-22.11.3955.7449971a3ec
lrwxrwxrwx 1 root root   88 Apr 29 16:56 system-17-link -> /nix/store/n8gm6yvssigrb3apzcv39x6g4ys5ylcp-nixos-system-lxc-nixos-22.11.740.7a6a010c3a1
```
Although, at this point, if I jump into `nix repl` and look at the nixos version, it does appear to be pointing to the latest NixOS version (which is system-16-link in my example).  So this at least looks correct??
```console
$ nix repl '<nixpkgs>'
nix-repl> lib.version
"22.11.3955.7449971a3ec"
```
I'm not sure I understand exactly the semantics of `nixos-rebuild switch` vs `nixos-rebuild boot`, or how exactly the `/nix/var/nix/profiles/` works.  It is not clear to me what is the "correct" thing to happen at each of these steps.

_edit_: Oh, I did a little more digging and I think I know why `nix repl` gives the seemingly correct nixpkgs version.

After I've rebooted, `root` still has the correct channel setup:
```console
$ id
uid=1000(me) gid=100(users) groups=100(users),1(wheel),17(audio),26(video),62(systemd-journal),131(docker),174(input)
$ echo $NIX_PATH
/home/me/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels
$ ls -lah /nix/var/nix/profiles/per-user/root/channels/nixos
lrwxrwxrwx 1 root root 61 Jan  1  1970 /nix/var/nix/profiles/per-user/root/channels/nixos -> /nix/store/br65raa171lc26pa2abqyqzimijmv2c4-nixos-22.11/nixos
$ cat /nix/store/br65raa171lc26pa2abqyqzimijmv2c4-nixos-22.11/nixos/.git-revision 
7449971a3ecf857b4a554cf79b1d9dcc1a4647d8
```
So `root`'s `nixos` channel does seem like it is setup correctly, it is just the system that is not:
```console
$ ls -l /run/
lrwxrwxrwx  1 root root    88 Apr 29 17:08 booted-system -> /nix/store/n8gm6yvssigrb3apzcv39x6g4ys5ylcp-nixos-system-lxc-nixos-22.11.740.7a6a010c3a1
lrwxrwxrwx  1 root root    88 Apr 29 17:08 current-system -> /nix/store/n8gm6yvssigrb3apzcv39x6g4ys5ylcp-nixos-system-lxc-nixos-22.11.740.7a6a010c3a1
```
Here, you can see that both `/run/booted-system` and `/run/current-system` are pointed at the previous version (as you would expect from the state of the `/nix/var/nix/profiles` directory, as shown above).
