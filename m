From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interpreters/lua: replace sourceVersion with lib.versions
Date: Mon, 27 Mar 2023 07:10:49 +0000
Message-ID: <206807.rc1148875125@nixpkgs.nixlore.dev>
In-Reply-To: <206807.patch.b37488002700@nixpkgs.nixlore.dev>
References: <206807@nixpkgs.nixlore.dev> <206807.patch.b37488002700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206807#discussion_r1148875125
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -14,7 +14,7 @@
>  , rockspecVersion ? version
>  
>  # by default prefix `name` e.g. "lua5.2-${name}"
> -, namePrefix ? "${lua.pname}${lua.sourceVersion.major}.${lua.sourceVersion.minor}-"
> +, namePrefix ? "${lua.pname}${lib.versions.majorMinor version}-"

This was a mistake.  See: https://github.com/NixOS/nixpkgs/pull/223349
