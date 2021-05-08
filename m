From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: fix build on Darwin
Date: Sat, 08 May 2021 19:12:09 +0000
Message-ID: <122069.rc628785705@nixpkgs.nixlore.dev>
In-Reply-To: <122069.rc628784461@nixpkgs.nixlore.dev>
References: <122069@nixpkgs.nixlore.dev> <122069.rc628784461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122069#discussion_r628785705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -48,6 +49,7 @@ let
>  
>      # Run the library tests as they don't have external dependencies
>      doCheck = true;
> +    checkInputs = [ getconf ];

I think it is included in glibc for linux. Darwin uses clang so it is not included there. Maybe we want to build it with gccStdenv instead. If not please put it behind stdenv.isDarwin just to be sure.
