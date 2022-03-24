From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 14:53:08 +0000
Message-ID: <165630.rc834398987@nixpkgs.nixlore.dev>
In-Reply-To: <165630.rc834386055@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev> <165630.rc834386055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630#discussion_r834398987
X-GitHub-Login: willcohen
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

Or put another way -- since webkitgtk is broken on darwin (https://github.com/NixOS/nixpkgs/pull/126101), and linux doesn't use it, there's not really a use case at the moment where `withWebKit` will evaluate to true, right?
