From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Mon, 18 Oct 2021 12:17:08 +0000
Message-ID: <140701.rc730861032@nixpkgs.nixlore.dev>
In-Reply-To: <140701.rc730404629@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev> <140701.rc730404629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#discussion_r730861032
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -12,11 +10,11 @@ let
> [...]
> -  version = "1.9.2";
> +  inherit (data) version;
>  
>    src = fetchurl {
>      url = "https://github.com/vector-im/element-web/releases/download/v${version}/element-v${version}.tar.gz";
> -    sha256 = "sha256-Qkn0vyZGvBAeOfTzxydWzjFQJwY39INAhwZNX4xsM7U=";
> +    sha256 = data.webHash;
>    };

I have added it as `passthru.updateScript` to element-desktop, which will result in a shared PR with a single commit `element-desktop: x -> y` that also includes the element-web update.
If you want it another way let me know.
