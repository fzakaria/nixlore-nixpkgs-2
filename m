From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uim: disable qt support
Date: Thu, 14 Sep 2023 14:53:21 +0000
Message-ID: <255091.rc1326083094@nixpkgs.nixlore.dev>
In-Reply-To: <255091.rc1325756703@nixpkgs.nixlore.dev>
References: <255091@nixpkgs.nixlore.dev> <255091.rc1325756703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255091#discussion_r1326083094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/uim/default.nix b/pkgs/tools/inputmethods/uim/default.nix
> @@ -6,7 +6,7 @@
>  , withGtk ? true
>  , withGtk2 ? withGtk, gtk2 ? null
>  , withGtk3 ? withGtk, gtk3 ? null
> -, withQt ? true
> +, withQt ? false # qt5 is broken and qt4 removed -> No qt support possible

TBH the comment you phrased seems more confusing then explaining. First of all, there is no reference to qt4 in the expression. The `withQt` seems to me like an old argument that was replaced / superseded at some point by `withQt5`. Hence, I'd remove completely `withQt` in favor of `withQt5`. Hence I'd rephrase the comment as follows:

```
# qt5 support is broken in uim
```

No need to mention qt4, and the word support is important here.
