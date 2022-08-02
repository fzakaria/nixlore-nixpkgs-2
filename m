From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Tue, 02 Aug 2022 10:32:02 +0000
Message-ID: <181948.rc935393109@nixpkgs.nixlore.dev>
In-Reply-To: <181948.rc933809188@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.rc933809188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r935393109
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> +{ lib
> +, stdenv
> +, fetchzip
> +, symlinkJoin
> +, withDebug ? false
> +, commonCxxFlags ? ""
> +, debugCxxFlags ? ""

> We should turn that on by default if `stdenv.hostPlatform.avxSupport` is true.

Isn't this option always `false`? On all machines I have access to with Nix it evaluates to `false` (as well as all SSE options), but all of them have sufficiently modern CPU.
