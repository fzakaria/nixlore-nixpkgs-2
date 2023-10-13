From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Fri, 13 Oct 2023 21:53:59 +0000
Message-ID: <253203.c1762289035@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1762289035
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I notice you are on NixOS 22.11, even though the latest stable is on 23.05.

Huh, even after upgrading to the following, I'm still having a hard time reproducing these errors: 
```bash
$ nix-shell -p nix-info --run "nix-info -m"              
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.7, NixOS, 23.11 (Tapir), 23.11.20231011.01441e1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos-22.05pre376605.f419dc5763c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Do you mind sharing how you're running the package? Also, could you share the contents of `~/.local/share/AM2RLauncher/Logs/AM2RLauncher.log`?  I've added `glib-networking` just as an experiment until I can reproduce or find the root cause; let me know if that makes any difference.

> Because AM2RLauncher only launches AM2R (which has a predictable set of dependencies), it'd probably be better to use a buildFHSEnv (or some variant of it).

The AM2R documentation uses `steam-run` in the directions for running on NixOS ([link](https://github.com/AM2R-Community-Developers/AM2R-Autopatcher-Linux#nix-including-nixos-1)). I can try to get `buildFHSEnv` working, but I predict that `steam-run` will be the more painless route.
