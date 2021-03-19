From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] haxe: 3.4.6 -> 4.2.1
Date: Fri, 19 Mar 2021 20:19:23 +0000
Message-ID: <116302.rc597952305@nixpkgs.nixlore.dev>
In-Reply-To: <116302.patch.94d7884fb648@nixpkgs.nixlore.dev>
References: <116302@nixpkgs.nixlore.dev> <116302.patch.94d7884fb648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116302#discussion_r597952305
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/neko/default.nix b/pkgs/development/compilers/neko/default.nix
> @@ -4,11 +4,11 @@
> [...]
> +  version = "2.3.0";
>  
>    src = fetchurl {
> -    url = "https://nekovm.org/media/neko-${version}-src.tar.gz";
> -    sha256 = "1qv47zaa0vzhjlq5wb71627n7dbsxpc1gqpg0hsngjxnbnh1q46g";
> +    url = "https://github.com/HaxeFoundation/neko/archive/v${builtins.replaceStrings [ "." ] [ "-" ] version}.tar.gz";
> +    sha256 = "sha256-hQ5+MXva8k7WUu/v+JwcshOAyhnyDmiilshPa61O6ZU=";
>    };

suggestion:
```nix
src = fetchFromGitHub {
  owner = "HaxeFoundation";
  repo = "neko";
  rev = "v" + (builtins.replaceStrings ["."] ["-"] version);
  # the following line might be incorrect, needs to be verified
  sha256 = "hQ5+MXva8k7WUu/v+JwcshOAyhnyDmiilshPa61O6ZU=";
};
```
