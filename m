From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: enable windows cross-compilation, make win-dll-hook link to distant dependancies
Date: Wed, 06 Sep 2023 22:14:41 +0000
Message-ID: <227818.rc1317883818@nixpkgs.nixlore.dev>
In-Reply-To: <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
References: <227818@nixpkgs.nixlore.dev> <227818.patch.a02761d722dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227818#discussion_r1317883818
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
> @@ -44,6 +45,9 @@
>  , static ? stdenv.hostPlatform.isStatic
>  , enableFramework ? false
>  , enableOptimizations ? false
> +# these dont build for windows
> +, withGdbm ? !stdenv.hostPlatform.isWindows
> +, withReadline ? !stdenv.hostPlatform.isWindows

Fedora has windows patches for these too

https://src.fedoraproject.org/rpms/mingw-gdbm/tree/rawhide
https://src.fedoraproject.org/rpms/mingw-readline/tree/rawhide
