From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: 1.18.0 -> 1.18.1
Date: Sun, 15 Nov 2020 12:41:45 +0000
Message-ID: <103849.rc523753529@nixpkgs.nixlore.dev>
In-Reply-To: <103849.patch.b2ff179da3d9@nixpkgs.nixlore.dev>
References: <103849@nixpkgs.nixlore.dev> <103849.patch.b2ff179da3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103849#discussion_r523753529
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -89,27 +89,17 @@ let
> [...]
>    };
>  
>    patches = [
>      ./fix_pkgconfig_includedir.patch
> -    # Fixes srt usage failing with
> -    #     Failed to open SRT: failed to set SRTO_LINGER (reason: Operation not supported: Bad parameters)
> -    # see https://github.com/Haivision/srt/issues/1374
> -    # Remove when https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/commit/84f8dbd932029220ee86154dd85b241911ea3891

Confirming this is in 1.18.1, with this backport:

https://gitlab.freedesktop.org/gstreamer/gst-plugins-bad/-/commit/0e4057ad1b4158453f0ef1a4b0abe4ffd0754cfd

![image](https://user-images.githubusercontent.com/399535/99185154-4abd9880-2748-11eb-820b-da24a7e67cc0.png)
