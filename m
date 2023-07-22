From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Sat, 22 Jul 2023 14:15:38 +0000
Message-ID: <244233.rc1271301912@nixpkgs.nixlore.dev>
In-Reply-To: <244233.rc1271299300@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev> <244233.rc1271299300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#discussion_r1271301912
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/typesense/default.nix b/pkgs/servers/search/typesense/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, nixosTests
> +}:
> +let
> +  inherit (stdenv.hostPlatform) system;
> +  throwSystem = throw "Unsupported system: ${system}";
> +
> +  sources = lib.importJSON ./sources.json;
> +  platform = sources.platforms.${system} or throwSystem;

please try to evaluate it with like a platform that is not listed aarch64 darwin or x86_64 darwin or i686 linux
