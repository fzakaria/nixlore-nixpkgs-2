From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 14:41:58 +0000
Message-ID: <165630.rc834386055@nixpkgs.nixlore.dev>
In-Reply-To: <165630.patch.3f171a9e885a@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev> <165630.patch.3f171a9e885a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630#discussion_r834386055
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

I think this is wrong. One can't build wxwidgets 3.1 on darwin without webkit.
