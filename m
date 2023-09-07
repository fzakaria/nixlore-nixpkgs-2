From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bzip2, zstd: Add enableStatic option
Date: Thu, 07 Sep 2023 18:51:49 +0000
Message-ID: <243161.rc1318997775@nixpkgs.nixlore.dev>
In-Reply-To: <243161.rc1271556915@nixpkgs.nixlore.dev>
References: <243161@nixpkgs.nixlore.dev> <243161.rc1271556915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243161#discussion_r1318997775
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchurl
> -, linkStatic ? with stdenv.hostPlatform; isStatic || isCygwin
> +, enableStatic ? with stdenv.hostPlatform; isStatic || isCygwin
> +, disableShared ? false

> I think we should name them both either enable or disable to be less confusing

Done.

> Do we need to assert that not both are disabled?

Probably not; currently that would result in no special flags being passed to `./configure`, which is probably OK and maybe handy for somebody sometime.
