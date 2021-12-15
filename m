From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: wxwidgets: fix build on darwin
Date: Wed, 15 Dec 2021 22:59:07 +0000
Message-ID: <150908.rc770102130@nixpkgs.nixlore.dev>
In-Reply-To: <150908.patch.c81e01e9b9ce@nixpkgs.nixlore.dev>
References: <150908@nixpkgs.nixlore.dev> <150908.patch.c81e01e9b9ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150908#discussion_r770102130
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/3.0/default.nix b/pkgs/development/libraries/wxwidgets/3.0/default.nix
> @@ -8,7 +8,7 @@
>  , compat24 ? false, compat26 ? true, unicode ? true
>  , withGtk2 ? true
>  , withWebKit ? false, webkitgtk

```suggestion
, withWebKit ? !stdenv.isDarwin, webkitgtk # Disable webkitgtk on darwin pending #126101
```
```suggestion
, withWebKit ? false, webkitgtk
```
