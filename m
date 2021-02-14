From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.capstone: aarch64 platform name
Date: Sun, 14 Feb 2021 15:00:10 +0000
Message-ID: <110548.rc575820762@nixpkgs.nixlore.dev>
In-Reply-To: <110548.rc575756058@nixpkgs.nixlore.dev>
References: <110548@nixpkgs.nixlore.dev> <110548.rc575756058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110548#discussion_r575820762
X-GitHub-Login: urbas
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
> +    substituteInPlace setup.py --replace manylinux1 manylinux2014

@SuperSandro2000: Indeed, that makes sense. I removed the conditional entirely. PTAL
