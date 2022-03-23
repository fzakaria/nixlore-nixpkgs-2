From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix building 3.1 on darwin
Date: Wed, 23 Mar 2022 02:18:20 +0000
Message-ID: <163335.rc832779466@nixpkgs.nixlore.dev>
In-Reply-To: <163335.patch.b22a1d153080@nixpkgs.nixlore.dev>
References: <163335@nixpkgs.nixlore.dev> <163335.patch.b22a1d153080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163335#discussion_r832779466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
> @@ -17,20 +17,21 @@
> [...]
> +, withWebKit ? stdenv.isDarwin
> +, webkitgtk
>  , darwin
>  }:
>  
>  assert withMesa -> libGLU != null && libGL != null;
> -assert withWebKit -> webkitgtk != null;
> +assert withWebKit -> webkitgtk != null || stdenv.isDarwin;

```suggestion
assert withWebKit -> stdenv.isDarwin;
```
