From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.3.3 -> 1.4.0 -> 1.5.0
Date: Tue, 15 Sep 2020 06:00:12 +0000
Message-ID: <97975.rc488405287@nixpkgs.nixlore.dev>
In-Reply-To: <97975@nixpkgs.nixlore.dev>
References: <97975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97975#discussion_r488405287
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9580,15 +9580,22 @@ in
> [...]
> +    llvmPackages = llvmPackages_10;
> +  };
> +  rust_1_46 = callPackage ../development/compilers/rust/1_46.nix {
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +    llvmPackages = llvmPackages_10;
>    };
> -  rust = rust_1_45;
> +  rust = rust_1_46;

Someone should check what version we use for building firefox right now and if this is affected by this change.
