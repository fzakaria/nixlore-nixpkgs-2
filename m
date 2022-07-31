From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nushell: 0.65.0 -> 0.67.0
Date: Sun, 31 Jul 2022 21:59:22 +0000
Message-ID: <183712.rc934044824@nixpkgs.nixlore.dev>
In-Reply-To: <183712.rc933590340@nixpkgs.nixlore.dev>
References: <183712@nixpkgs.nixlore.dev> <183712.rc933590340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183712#discussion_r934044824
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -21,16 +21,16 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-KgXhmAOJaAvmNuDqSaW+h6GF5rWYgj8/wn+vz9V9S7M=";
> +    sha256 = "sha256-PaPj2hbObY4wXubN3Mvr0TlpI13Zgkey90qAgpB0qOo=";
>    };
>  
> -  cargoSha256 = "sha256-YqtM/1p6oP0+E0rYSFPeCbof06E81eC2PZIwkU7J0I4=";
> +  cargoSha256 = "sha256-4gYafGaQu+UWMQoQ9bf8Cm5rKZhO5ZbKDOitC4HXNdI=";
>    # Since 0.34, nu has an indirect dependency on `zstd-sys` (via `polars` and

It doesn't really matter honestly, ideally it would be in the `Cargo.toml` so it's future proof to more `zstd-sys` dependents, but depending on how often upstream changes its dependencies, the patch will probably have to be regenerated at some point so it could be just done then. 

But now that I think about it, the dependency in the `Cargo.toml` should probably be the package which directly consumes the `pkg-config` feature flag, which is `zstd-sys`, as a matter of form/correctness. What do you think, am I just nitpicking here?

(Also, this patch will hopefully be made redundant in the future. When I get a chance, I'll send a patch upstream to allow setting this option, so we won't have to patch it at all for the next version. (Anyone else interested can PR this change upstream, I don't mind -- I'm just also happy to do it.))
