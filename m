From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spaceship not installed properly after upgrade - $fpath issue?
Date: Mon, 09 May 2022 16:14:49 +0000
Message-ID: <172213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172213
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some time between 1 May (22.05pre372961.e10da1c7f54) and 9 May (22.05pre375061.c777cdf5c56), something seems to have changed so that spaceship-prompt is no longer installed properly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and configure zsh + spaceship.
2. Verify that spaceship prompt is working.
3. nixos-upgrade to 22.05pre375061.c777cdf5c56.
4. Notice that prompts are messed up.
5. Be sad.

### Expected behavior
I'd like the spaceship prompt back.

### Screenshots

Not applicable.

### Additional context

Prior to today, my last `nixos-rebuild` was on 1 May. In a shell that was launched _before_ that rebuild, spaceship is listed as an available theme. Note that `$fpath` includes a lot of things.

```console
$ prompt -l
Currently available prompt themes:
adam1 adam2 bart bigfade clint default elite2 elite fade fire off oliver pws redhat restore suse walters zefram spaceship
$ echo $fpath
/nix/store/fwhaaayd1synhlkipap9jnh2xjvmkk5i-zsh-5.8.1/share/zsh/5.8.1/functions /run/current-system/sw/share/zsh/site-functions /run/current-system/sw/share/zsh/5.8.1/functions /run/current-system/sw/share/zsh/vendor-completions /nix/var/nix/profiles/default/share/zsh/site-functions /nix/var/nix/profiles/default/share/zsh/5.8.1/functions /nix/var/nix/profiles/default/share/zsh/vendor-completions /etc/profiles/per-user/amy/share/zsh/site-functions /etc/profiles/per-user/amy/share/zsh/5.8.1/functions /etc/profiles/per-user/amy/share/zsh/vendor-completions /home/amy/.nix-profile/share/zsh/site-functions /home/amy/.nix-profile/share/zsh/5.8.1/functions /home/amy/.nix-profile/share/zsh/vendor-completions
```

I then did a `nixos-rebuild` today (9 May). In a shell that was launched _after_ that rebuild, spaceship is no longer there. Also, `$fpath` is much shorter.

```console
> prompt -l
Currently available prompt themes:
adam1 adam2 bart bigfade clint default elite2 elite fade fire off oliver pws redhat restore suse walters zefram
> echo $fpath
/nix/store/9har53kbyf8b13d9h5kdywkiiwr17a9i-zsh-5.8.1/share/zsh/5.8.1/functions
```

### Notify maintainers

@r-ryantm 
@Vonfry
@malob

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.34, NixOS, 22.05 (Quokka), 22.05pre375061.c777cdf5c56`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220503_9489b4b`
 - channels(amy): `""`
 - channels(root): `"nixos, stable-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172213
