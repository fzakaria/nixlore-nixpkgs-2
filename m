From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python39Packages.opensfm: init at 0.5.2
Date: Sat, 01 Jan 2022 21:37:28 +0000
Message-ID: <152957.rc777140694@nixpkgs.nixlore.dev>
In-Reply-To: <152957.rc777055130@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev> <152957.rc777055130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957#discussion_r777140694
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      checkInputs = [ pytestCheckHook ];
> +      dontUseCmakeBuildDir = true;
> +      dontUseCmakeConfigure = true;
> +      cmakeFlags = [
> +        "-Bcmake_build"
> +        "-Sopensfm/src"
> +      ];
> +      patches = [ ./fix-cmake.patch ];

This cannot be fetched from upstream. The upstream is using custom `Find*.cmake` modules and distributes an intree copy of `gtest` which breaks automatic cmake package discovery. I'm deleting these `Find*` files and the gtest copy, adjusting the root `CMakeLists.txt` accordingly

We cannot upstream this right away, because it's a lot of changes I might struggle to defend, but I'll definitely try to get in touch with them
