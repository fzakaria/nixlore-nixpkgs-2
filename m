From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Darwin Application Launcher creation expression
Date: Fri, 12 Nov 2021 08:40:46 +0000
Message-ID: <131891.rc748068675@nixpkgs.nixlore.dev>
In-Reply-To: <131891.r804530180@nixpkgs.nixlore.dev>
References: <131891@nixpkgs.nixlore.dev> <131891.r804530180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131891#discussion_r748068675
X-GitHub-Login: uri-canva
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

What's the oldest version of macOS current nixpkgs supports? 10.9 was many years ago, we might not need this patch.
