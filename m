From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] webkitgtk: Fix Darwin issues
Date: Tue, 08 Jun 2021 14:18:05 +0000
Message-ID: <126101.rc647487875@nixpkgs.nixlore.dev>
In-Reply-To: <126101.rc646849718@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev> <126101.rc646849718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101#discussion_r647487875
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -222,6 +230,17 @@ stdenv.mkDerivation rec {
>      sed 43i'#include <CommonCrypto/CommonCryptor.h>' -i Source/WTF/wtf/RandomDevice.cpp
>    '';
> 
> +  postInstall = ''
> +    mv $out/libexec/MiniBrowser $out/bin/MiniBrowser

Good point. I did a bit of research and it seems that sandboxing isn't enabled for MiniBrowser, so that would be problematic if people started using it for normal browsing. I'll put it back to `libexec` in the next commit.

I think we can reconsider this after Nixpkgs WebKitGTK has switched to GTK 4, though. With GTK 4, [sandboxing will become mandatory on WebKitGTK][1]. With that fixed, MiniBrowser should be secure as any other WebKitGTK-based browser. MiniBrowser itself just deals with GTK windows and dialogs, delegating rest of the work to `WebKitWebView`. All the security heavy-lifting should be done in WebKit, so as long as `WebKitWebView` is secure by default, I believe it's safe for normal use.

[1]: https://blogs.gnome.org/mcatanzaro/2020/03/31/sandboxing-webkitgtk-apps/
