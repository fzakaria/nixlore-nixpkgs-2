From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.1 -> 1.12.0, build from source
Date: Wed, 18 Oct 2023 18:47:40 +0000
Message-ID: <259901.rc1364363192@nixpkgs.nixlore.dev>
In-Reply-To: <259901.patch.e29677c5187b@nixpkgs.nixlore.dev>
References: <259901@nixpkgs.nixlore.dev> <259901.patch.e29677c5187b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259901#discussion_r1364363192
X-GitHub-Login: sikmir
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

How to update deps.json on next release?
