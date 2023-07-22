From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Sat, 22 Jul 2023 14:03:55 +0000
Message-ID: <244233.rc1271300642@nixpkgs.nixlore.dev>
In-Reply-To: <244233.rc1271299300@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev> <244233.rc1271299300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#discussion_r1271300642
X-GitHub-Login: oddlama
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

Good question, I don't actually know. I copied the pattern from somewhere else in nixpkgs (e.g. https://github.com/NixOS/nixpkgs/blob/2db7b837401df50dd66788827aeaadbdb09a3009/pkgs/misc/urbit/default.nix#L22)
