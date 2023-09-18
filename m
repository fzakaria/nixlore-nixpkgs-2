From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault in update-desktop-database
Date: Mon, 18 Sep 2023 20:04:33 +0000
Message-ID: <255953.c1724290106@nixpkgs.nixlore.dev>
In-Reply-To: <255953@nixpkgs.nixlore.dev>
References: <255953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255953#issuecomment-1724290106
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using `nix build .#nixosConfigurations.testutil.config.system.boot.toplevel`, but `nixos-rebuild build-vm --flake .#testutil` is good enough. I've run this on a fresh system isolated from my own binary cache and am unable to reproduce it. Sorry, I'll try that first next time.

Thanks for the suggestion @delroth, I'm running those now. I'll assume this is a *me* problem.

---
```
adam@blank ~/tmp/util-repro took 5s
─❯ nix log /nix/store/v5fngxa34wzafyk7ajc50syjb4nn1mz9-system-path.drv
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/v5fngxa34wzafyk7ajc50syjb4nn1mz9-system-path.drv^*'
created 6351 symlinks in user environment
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 22:    31 Segmentation fault      (core dumped) /nix/store/723nhfsks9yhm1dig5pbldjivglnnj1m-desktop-file-utils-0.26/bin/update-desktop-database $out/share/applications

adam@blank ~/tmp/util-repro
─❯ sudo journalctl -k -e --lines 2 | bat
Sep 18 16:02:49 blank kernel: update-desktop-[2367595]: segfault at 0 ip 00007ffff7ecd001 sp 00007fffffff7290 error 6 in libglib-2.0.so.0.7600.4[7ffff7e9c000+97000] likely on CPU 16 (core 4, socket 0)
Sep 18 16:02:49 blank kernel: Code: 48 89 ef e8 11 fe ff ff 48 85 db 75 ec 48 8b 7d 08 48 85 ff 74 0d e8 9e 7b ff ff 48 c7 45 08 00 00 00 00 48 83 7d 00 00 74 00 <00> 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
```
