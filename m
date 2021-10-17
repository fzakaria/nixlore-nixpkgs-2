From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sun, 17 Oct 2021 12:07:03 +0000
Message-ID: <140701.rc730404629@nixpkgs.nixlore.dev>
In-Reply-To: <140701.patch.d46005e99d0f@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev> <140701.patch.d46005e99d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#discussion_r730404629
X-GitHub-Login: Ma27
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

You may want to add `passthru.updateScript` here.

cc @ryantm question: is r-ryantm able to deal with update scripts that touch two packages at the same time? (otherwise, it may not be a good idea).
