From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 11 Oct 2022 19:04:42 +0000
Message-ID: <194310.rc992685784@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc986876309@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc986876309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r992685784
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl-impersonate/update.py b/pkgs/tools/networking/curl-impersonate/update.py
> @@ -0,0 +1,104 @@
> +#!/usr/bin/env nix-shell

I get that, but to avoid vendoring we would need to also seprately build compatible libs (with some of the curl-impersonate patches for at least boringssl) and bypass the curl-impersonate makefile entirely to write our own build logic (since it expects to build libs with custom options itself)

I'll assess how much work it would be sometime in the next few days to get an idea of what it would take to implement (including upfront difficulty in rewriting all of the relevant source files and in continued maintenance costs)

Also yeah as it is now the static build of NSS in this package is missing the patches to set an `NSS_LIB_DIR` (even if that doesn't really provide any value to curl-impersonate). I don't remember other Nix-specific patches this would be missing off the top of my head, but there may be one in boringssl to set a `NIX_SSL_DIR`, idk
