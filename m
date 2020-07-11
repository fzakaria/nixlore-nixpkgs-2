From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Sat, 11 Jul 2020 18:23:16 +0000
Message-ID: <92929.rc453221151@nixpkgs.nixlore.dev>
In-Reply-To: <92929.patch.1b7ca69ecc47@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev> <92929.patch.1b7ca69ecc47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#discussion_r453221151
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -279,6 +290,8 @@ in
>       "/share/postgresql"
>      ];
>  
> +    system.extraDependencies = lib.optional (cfg.checkConfig && pkgs.stdenv.hostPlatform == pkgs.stdenv.buildPlatform) configFileCheck;

It's not good UX to silently skip the syntax check when cross-building a system and having `checkConfig` set to `true`. In that case an assertion should be thrown IMHO.
