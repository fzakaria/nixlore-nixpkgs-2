From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Thu, 19 Oct 2023 05:08:03 +0000
Message-ID: <259901.rc1364890920@nixpkgs.nixlore.dev>
In-Reply-To: <259901.rc1364363192@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.rc1364363192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1364890920
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
> @@ -1,49 +1,79 @@
> [...]
> +      hash = "sha256-hqYU5ImmpqBR+UUhh2CctCCZTLJheHEZutFFIW/bfIA=";
>      };
> -    aarch64-darwin = x86_64-darwin;
> -  };
> -  src = srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system for package localsend: ${stdenv.hostPlatform.system}");
>  
> -  appimageContents = appimageTools.extract { inherit pname version src; };
> +    depsListFile = ./deps.json;

Remove this line and the vendorHash, then build the package. This file will be generated.
