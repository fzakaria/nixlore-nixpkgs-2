From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Tue, 28 Jul 2020 16:45:11 +0000
Message-ID: <93654.c665150289@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-665150289
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reguarding the question of the module storage part, one approach that can be to do something like:
> 
> ```nix
>       serviceConfig = rec {
>         User = cfg.user;
>         Group = cfg.group;
>         StateDirectory = "jellyfin";
>         CacheDirectory = "jellyfin";
>         db_version = pkgs.lib.versions.majorMinor pkgs.jellyfin.version;
>         ExecStart = "${pkgs.jellyfin}/bin/jellyfin --datadir '/var/lib/${StateDirectory}/${db_version}' --cachedir '/var/cache/${CacheDirectory}'";
>         Restart = "on-failure";
>       };
> ```
> 
> This is the kind of approach that is used for postgresql. This is not perfect since after an upgrade you tend to have old state dir that dangle around forever. But if the main concern is about keeping old version of the data before a major upgrade, it kind of does the trick (considering that you never actually upgrade, but only create a fresh instance).

That actually is a good idea. Wonderful, thank you. I'll make those modifications soon as I get the chance today.

@lsix My only question is, does this mean setup will have to be done anew after every upgrade?



> Jellyfin 10.6.1 released a few hours ago, could you update the derivation?

Yep definitely, should help some with the mem leaks this version can have.
