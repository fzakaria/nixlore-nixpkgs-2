From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/typesense: init at 0.24.1
Date: Sat, 22 Jul 2023 14:37:13 +0000
Message-ID: <244233.rc1271303962@nixpkgs.nixlore.dev>
In-Reply-To: <244233.rc1271299300@nixpkgs.nixlore.dev>
References: <244233@nixpkgs.nixlore.dev> <244233.rc1271299300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244233#discussion_r1271303962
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

It refuses evaluation because I set `meta.platforms`. Is that correct or should something else be happening?

```
nix-repl> outputs.legacyPackages.aarch64-darwin.typesense
error: Package ‘typesense-0.24.1’ in /nix/store/3ypa6p1i7s9p2wnjnbwc9fmrb5mkjgkg-source/pkgs/servers/search/typesense/default.nix:43 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
         package.meta.platforms = [
           "x86_64-linux"
           "aarch64-linux"
           "x86_64-darwin"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.
[...]
```
