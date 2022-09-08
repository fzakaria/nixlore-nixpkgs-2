From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs static libuv compilation error
Date: Thu, 08 Sep 2022 12:57:22 +0000
Message-ID: <189650.rc965937576@nixpkgs.nixlore.dev>
In-Reply-To: <189650.rc965934244@nixpkgs.nixlore.dev>
References: <189650@nixpkgs.nixlore.dev> <189650.rc965934244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189650#discussion_r965937576
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -54,6 +54,15 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = lib.optionals stdenv.isDarwin [ ApplicationServices CoreServices ];
> +  patches = [
> +    # Fix tests for statically linked variant
> +    # upstream PR is https://github.com/libuv/libuv/pull/3735
> +    (fetchpatch {
> +          url = "https://patch-diff.githubusercontent.com/raw/libuv/libuv/pull/3735.patch";
> +          sha256 = "sha256-6XsjrseD8a+ny887EKOX0NmHocLMXGf2YL13vkNHUZ0=";
> +        })

ah good catch I glanced over this without noticing this is using non deterministic api.
