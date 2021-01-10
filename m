From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Qt: Do not require mkDerivation
Date: Sun, 10 Jan 2021 23:44:53 +0000
Message-ID: <108888.rc554641589@nixpkgs.nixlore.dev>
In-Reply-To: <108888.patch.3320cdf9f1d9@nixpkgs.nixlore.dev>
References: <108888@nixpkgs.nixlore.dev> <108888.patch.3320cdf9f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108888#discussion_r554641589
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -9,19 +9,6 @@ args:
> [...]
> -
> -    cmakeFlags =
> -      (args.cmakeFlags or [])
> -      ++ [
> -        ("-DCMAKE_BUILD_TYPE=" + (if debug then "Debug" else "Release"))
> -      ];
> -
>      enableParallelBuilding = args.enableParallelBuilding or true;

This should be redundant as both cmake and qmake setup hooks already enable this by default.
