From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Mon, 31 Oct 2022 20:53:12 +0000
Message-ID: <196885.rc1009861996@nixpkgs.nixlore.dev>
In-Reply-To: <196885.patch.ffefe17d31c8@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev> <196885.patch.ffefe17d31c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#discussion_r1009861996
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -18,73 +18,91 @@ let
> [...]
> +      platforms = lib.platforms.all;
> +    };
>    };
> +in
> +if (conf == { }) then unwrapped else
> +stdenv.mkDerivation rec {
> +  pname = "${unwrapped.pname}-wrapped";
> +  inherit (unwrapped) version src meta;

```suggestion
  inherit (unwrapped) version meta;
```
