From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 17 Oct 2021 17:22:28 +0000
Message-ID: <140701.rc730448616@nixpkgs.nixlore.dev>
In-Reply-To: <140701.rc730404629@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev> <140701.rc730404629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#discussion_r730448616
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

So do you want to create two seperate commits locally, or is one automatic commit "element-desktop: xyz -> xyz" that also updates element-web fine?
