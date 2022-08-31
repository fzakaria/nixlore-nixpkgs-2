From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmm: init at 7.7.0
Date: Wed, 31 Aug 2022 09:16:01 +0000
Message-ID: <188970.rc959356443@nixpkgs.nixlore.dev>
In-Reply-To: <188970.rc958842818@nixpkgs.nixlore.dev>
References: <188970@nixpkgs.nixlore.dev> <188970.rc958842818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188970#discussion_r959356443
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openmm/default.nix b/pkgs/development/python-modules/openmm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  dontUseSetuptoolsBuild = true;
> +  dontUsePipInstall = true;
> +  dontUseSetuptoolsCheck = true;
> +
> +  cmakeFlags = [
> +    "-DCMAKE_C_COMPILER=${clang}/bin/clang"
> +    "-DCMAKE_CXX_COMPILER=${clang}/bin/clang++"

There is: 
http://docs.openmm.org/7.1.0/userguide/library.html#installing-on-linux-and-mac
and
http://docs.openmm.org/7.1.0/userguide/library.html#mac-and-linux-clang-or-gcc

Basically performance on CPU is much better with Clang and I would argue that for a package like OpenMM this is of importance. I will make Clang optional but enable by default. :slightly_smiling_face:
