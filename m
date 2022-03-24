From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 15:05:20 +0000
Message-ID: <165630.rc834413038@nixpkgs.nixlore.dev>
In-Reply-To: <165630.rc834386055@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev> <165630.rc834386055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630#discussion_r834413038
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

Ah I see it now @knl, you sidestepped webkitgtk on darwin via https://github.com/NixOS/nixpkgs/pull/163335/files#diff-fbc90381d9c2869d8bd91c09e8f3d90ac863518a20896cec053d464bf316c063R79-R80. Just updated to have this PR exclusively revert the assert.
