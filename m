From: "ken-matsui" <ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgit2: enable static build
Date: Sat, 16 Jul 2022 18:41:08 +0000
Message-ID: <181754.rc922709104@nixpkgs.nixlore.dev>
In-Reply-To: <181754.rc922708490@nixpkgs.nixlore.dev>
References: <181754@nixpkgs.nixlore.dev> <181754.rc922708490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181754#discussion_r922709104
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgit2/default.nix b/pkgs/development/libraries/libgit2/default.nix
> @@ -11,6 +11,7 @@
>  , http-parser
>  , libiconv
>  , Security
> +, static ? stdenv.hostPlatform.isStatic

@alyssais 

Actually, I'd like to use this on my pkg: https://github.com/NixOS/nixpkgs/pull/178258

The build, however, failed because libgit2 provides no static library.

https://logs.nix.ci/?key=nixos/nixpkgs.178258&attempt_id=d45207c8-b5ae-4d4f-98a0-ec8740cbfecc

The way to provide static libs is the same with OpenSSL.

https://github.com/NixOS/nixpkgs/pull/178258/files#diff-9ef181cfa53a0525427ee77a47e88808db67f1d6108870ab58c6c3db89a3f021R116
