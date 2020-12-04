From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: 0.0.12 -> 0.0.13
Date: Fri, 04 Dec 2020 23:33:36 +0000
Message-ID: <105916.c739076748@nixpkgs.nixlore.dev>
In-Reply-To: <105916@nixpkgs.nixlore.dev>
References: <105916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105916#issuecomment-739076748
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> That seems to be a canary issue, and not pursuant to this PR.

`mesa` and `libdrm` definitely become part of the `discord` closure in this PR so it kind of is


> ```
> /nix/store/i9v8ym6dkrv71a1zc0v629x9kbdyxg1s-discord-canary-0.0.116/bin/DiscordCanary: error while loading shared libraries: libgbm.so.1: cannot open shared object file: No such file or directory
> ```

Thanks, I'm really not sure why that would be the case, `autoPatchelfHook` properly picks up both `mesa` and `libdrm` and adds it to the RPATH of `opt/Discord/.Discord-wrapped`, which should absolutely make the closure pick it up as well, that's the case for me locally anyways:
```
[ldesgoui@desktop:~/nixpkgs]$ nix why-depends -f . discord mesa
/nix/store/spy6rbhxlbjj6pah60xw2zh1jjcgfxz5-discord-0.0.13
╚═══opt/Discord/.Discord-wrapped: …f-libdrm-2.4.103/lib:/nix/store/ykhbhngnhp4ar3ghzcp6djqsvs4gi49r-mesa-20.2.2/lib:/nix/store/i7qv…
    => /nix/store/ykhbhngnhp4ar3ghzcp6djqsvs4gi49r-mesa-20.2.2

[ldesgoui@desktop:~/nixpkgs]$ nix why-depends -f . discord libdrm
/nix/store/spy6rbhxlbjj6pah60xw2zh1jjcgfxz5-discord-0.0.13
╚═══opt/Discord/.Discord-wrapped: …rkr-expat-2.2.10/lib:/nix/store/5j88hw0aw0f43z24fv2fscfilpprxl3f-libdrm-2.4.103/lib:/nix/store/y…
    => /nix/store/5j88hw0aw0f43z24fv2fscfilpprxl3f-libdrm-2.4.103
```
I'm not sure what could be going wrong for you for this to be happening
