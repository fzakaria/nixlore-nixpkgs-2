From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cool-retro-term 1.1.1 -> 1.2.0
Date: Wed, 28 Sep 2022 02:41:58 +0000
Message-ID: <191829.rc981888496@nixpkgs.nixlore.dev>
In-Reply-To: <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
References: <191829@nixpkgs.nixlore.dev> <191829.patch.d33d55c2b2c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191829#discussion_r981888496
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/cool-retro-term/default.nix b/pkgs/applications/terminal-emulators/cool-retro-term/default.nix
> @@ -1,22 +1,22 @@
> [...]
>      rev = version;
> -    sha256 = "0mird4k88ml6y61hky2jynrjmnxl849fvhsr5jfdlnv0i7r5vwi5";
> +    sha256 = "PewHLVmo+RTBHIQ/y2FBkgXsIvujYd7u56JdFC10B4c=";
>    };
>  
>    patchPhase = ''
>      sed -i -e '/qmltermwidget/d' cool-retro-term.pro
>    '';

I would replace this with the following as a patch file. That way the intent is clear and other patch files can be added. Replacing phases completely like this causes problems in overrides.

`use-system-qmltermwidget.patch`

```
diff --git a/cool-retro-term.pro b/cool-retro-term.pro
index 851f0b4..b24c473 100644
--- a/cool-retro-term.pro
+++ b/cool-retro-term.pro
@@ -2,7 +2,6 @@ TEMPLATE = subdirs
 
 CONFIG += ordered
 
-SUBDIRS += qmltermwidget
 SUBDIRS += app
 
 desktop.files += cool-retro-term.desktop
```
