From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 14:17:24 +0000
Message-ID: <122800.rc631844035@nixpkgs.nixlore.dev>
In-Reply-To: <122800.rc631796321@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev> <122800.rc631796321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#discussion_r631844035
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cxxopts/default.nix b/pkgs/development/libraries/cxxopts/default.nix
> @@ -17,11 +17,14 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  # Conflict on case-insensitive filesystems.
> +  dontUseCmakeBuildDir = true;

> I think an alternate dir would look like

Never mind, yours looks definitely cleaner.



> I'm not familiar with these packages to know what that would do with ydotool.

Let's hope @WilliButz can give some advice.
