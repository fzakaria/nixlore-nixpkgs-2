From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix building 3.1 on darwin
Date: Wed, 23 Mar 2022 07:55:25 +0000
Message-ID: <163335.rc832956271@nixpkgs.nixlore.dev>
In-Reply-To: <163335.rc832779623@nixpkgs.nixlore.dev>
References: <163335@nixpkgs.nixlore.dev> <163335.rc832779623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163335#discussion_r832956271
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
> @@ -17,20 +17,21 @@
> [...]
>  , unicode ? true
> -, withGtk2 ? true
> +, withGtk2 ? (!stdenv.isDarwin)
>  , withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
> -, withWebKit ? false, webkitgtk
> +, withWebKit ? stdenv.isDarwin
> +, webkitgtk
>  , darwin

Gladly! I just took the existing style and was wondering why it's only having darwin.
