From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 21 Aug 2022 19:21:28 +0000
Message-ID: <187775.rc950889073@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r950889073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -140,6 +140,9 @@ buildBazelPackage rec {
>      "--cxxopt=-Wno-error=type-limits"
>  
>      "--define=wasm=${wasmRuntime}"
> +
> +    # prevent builds from being oomkilled
> +    "--jobs=8"

This should use NIX_BUILD_CORES.
