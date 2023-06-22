From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: doas ignores environment variables set up in PAM, leading to many issues on NixOS
Date: Thu, 22 Jun 2023 11:00:05 +0000
Message-ID: <158988.c1602438970@nixpkgs.nixlore.dev>
In-Reply-To: <158988@nixpkgs.nixlore.dev>
References: <158988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158988#issuecomment-1602438970
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ I ran into this when running `doas nixos-rebuild switch --flake .`... Flakes require `git`, which I have installed via home-manager, but when running under doas, `git` cannot be found.

At first I assumed `keepEnv` wasn't being applied correctly, however the generated `/etc/doas.conf` has it present. Investigating further it looks like `PATH` isn't being "kept" by keepEnv, but other variables are:

```
$ which git
/home/matt/.nix-profile/bin/git

$ doas which git
which: no git in (/bin:/sbin:/usr/bin:/usr/sbin:/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin:/usr/local/bin:/usr/local/sbin)

$ echo $PATH
/run/wrappers/bin:/home/matt/.nix-profile/bin:/etc/profiles/per-user/matt/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin

$ doas bash -c 'echo $PATH'
/bin:/sbin:/usr/bin:/usr/sbin:/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin:/usr/local/bin:/usr/local/sbin

$ export FOO=bar

$ doas bash -c 'echo $FOO'
bar
```

Assuming this is because PATH is set by pam as per this issue.

Can the workaround be included in my nix system configuration or does it need to be added to nixpkgs instead?
