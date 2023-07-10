From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {nickel,nls}: 1.0.0 -> 1.1.1
Date: Mon, 10 Jul 2023 17:01:43 +0000
Message-ID: <242669.rc1258603385@nixpkgs.nixlore.dev>
In-Reply-To: <242669.rc1258598805@nixpkgs.nixlore.dev>
References: <242669@nixpkgs.nixlore.dev> <242669.rc1258598805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242669#discussion_r1258603385
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nickel/default.nix b/pkgs/development/interpreters/nickel/default.nix
> @@ -1,21 +1,28 @@
> [...]
>    };
>  
> -  cargoHash = "sha256-lrRCc5kUekUHrJTznR8xRiLVgQLJ/PsMP967PS41UJU=";
> +  cargoHash = "sha256-qPKAozFXv94wgY99ugjsSuaN92SXZGgZwI2+7UlerHQ=";
> +
> +  cargoBuildFlags = [ "-p nickel-lang-cli" ];
> +
> +  nativeBuildInputs = [

The dependency [`pyo3`](https://crates.io/crates/pyo3) requires Python for the build or it fails.
It's both required for building `nickel-lang-cli` as well as `nickel-lang-lsp`.
