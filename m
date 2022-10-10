From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Mon, 10 Oct 2022 15:08:57 +0000
Message-ID: <194310.rc991394337@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986876309@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986876309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r991394337
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/update.py b/pkgs/tools/networking/curl-impersonate/update.py
> @@ -0,0 +1,104 @@
> +#!/usr/bin/env nix-shell

We do need to fetch at least BoringSSL and NSS, as @lwthiker mentioned it being sensitive to those versions, and we would still have to parse the makefile to know where to name the sources for nghttp2 and brotli so that the build script can configure them

I'm not sure trying to avoid vendoring those two dependency source URLs is worth it either given it seems to require building them from source anyway, and if we use all of the vendored deps rather than some, automation is somewhat easier for package updates and maintenance burden is lower

I've rewritten the updater script in bash now, though, if that helps

Any thoughts @SuperSandro2000? (thanks you again for the reviews!)
