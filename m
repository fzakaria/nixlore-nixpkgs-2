From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 15:07:12 +0000
Message-ID: <165630.rc834414928@nixpkgs.nixlore.dev>
In-Reply-To: <165630.rc834386055@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev> <165630.rc834386055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630#discussion_r834414928
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK31.nix b/pkgs/development/libraries/wxwidgets/wxGTK31.nix
> @@ -19,7 +19,7 @@
>  , unicode ? true
>  , withGtk2 ? (!stdenv.isDarwin)
>  , withMesa ? lib.elem stdenv.hostPlatform.system lib.platforms.mesaPlatforms
> -, withWebKit ? stdenv.isDarwin
> +, withWebKit ? false

I confirmed that one can build wxwidgets 3.1.5 on both darwin and linux, and on darwin it works with webkit (in which case, it doesn't use webkitgtk) -- so why remove that?

Of course, many packages are broken on darwin, and we should work on fixing that situation. I just don't see how changing this default to false on darwin helps.
