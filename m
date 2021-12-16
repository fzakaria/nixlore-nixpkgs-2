From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: wxwidgets: fix build on darwin
Date: Thu, 16 Dec 2021 15:41:45 +0000
Message-ID: <150908.rc770658765@nixpkgs.nixlore.dev>
In-Reply-To: <150908.patch.c81e01e9b9ce@nixpkgs.nixlore.dev>
References: <150908@nixpkgs.nixlore.dev> <150908.patch.c81e01e9b9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150908#discussion_r770658765
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
> @@ -7,8 +7,8 @@
>  , libGLU, libGL
>  , compat24 ? false, compat26 ? true, unicode ? true
>  , withGtk2 ? true
> -, withWebKit ? false, webkitgtk
> -, AGL, Carbon, Cocoa, Kernel, QTKit
> +, withWebKit ? !stdenv.isDarwin, webkitgtk  # Disable webkitgtk on darwin pending #126101

Actually, the original value was already false, so setting it to `!stdenv.isDarwin` would enable it on non-darwin. And I don't see any override in all-packages.nix
```suggestion
, withWebKit ? false, webkitgtk
```
