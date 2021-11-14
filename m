From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Sun, 14 Nov 2021 12:00:56 +0000
Message-ID: <131891.rc748844103@nixpkgs.nixlore.dev>
In-Reply-To: <131891.rc748068675@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.rc748068675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748844103
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/makeicns/patch-IconFamily.m.diff b/pkgs/applications/graphics/makeicns/patch-IconFamily.m.diff
> @@ -0,0 +1,57 @@
> +--- makeicns/IconFamily.m	2012-01-19 22:16:19.000000000 +0100
> ++++ IconFamily.m	2013-10-29 15:51:30.000000000 +0100
> +@@ -85,7 +85,9 @@
> +
> + + (Handle) get32BitDataFromBitmapImageRep:(NSBitmapImageRep*)bitmapImageRep requiredPixelSize:(int)requiredPixelSize;
> +
> ++#if MAC_OS_X_VERSION_MIN_REQUIRED < 1090

It looks like this patch removes these functions as they've been deprecated on later versions of MacOS.  I've changed the patch so it explicitly removes this code rather than using the preprocessor to remove it.
