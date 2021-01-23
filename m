From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.capstone: aarch64 platform name
Date: Sat, 23 Jan 2021 12:20:20 +0000
Message-ID: <110548.rc563146297@nixpkgs.nixlore.dev>
In-Reply-To: <110548.patch.b84835ebde69@nixpkgs.nixlore.dev>
References: <110548@nixpkgs.nixlore.dev> <110548.patch.b84835ebde69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110548#discussion_r563146297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/capstone/default.nix b/pkgs/development/python-modules/capstone/default.nix
> @@ -1,21 +1,24 @@
> [...]
>    src = capstone.src;
>    sourceRoot = "${capstone.name}/bindings/python";
>  
>    postPatch = ''
>      ln -s ${capstone}/lib/libcapstone${stdenv.targetPlatform.extensions.sharedLibrary} prebuilt/
>      ln -s ${capstone}/lib/libcapstone.a prebuilt/
> +  '' + lib.optionalString stdenv.targetPlatform.isAarch64 ''
> +    sed -i 's/manylinux1/manylinux2014/' setup.py

I would prefer using substituteInPlace because it throws a warning when it no longer matches.
