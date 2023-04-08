From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Sat, 08 Apr 2023 16:53:04 +0000
Message-ID: <149715.rc1161133859@nixpkgs.nixlore.dev>
In-Reply-To: <149715.rc1160744379@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev> <149715.rc1160744379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#discussion_r1161133859
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -55,45 +58,6 @@ in
>          StateDirectory = "jellyfin";
>          CacheDirectory = "jellyfin";
>          ExecStart = "${cfg.package}/bin/jellyfin --datadir '/var/lib/${StateDirectory}' --cachedir '/var/cache/${CacheDirectory}'";

I'm personally not a big fan of adding a `dataDir` option, as this makes it complicated to use `StateDirectory=`. I personally don't find the need to move `datadir` elsewhere. Do you have a usecase?
