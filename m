From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Mon, 13 Jul 2020 18:21:01 +0000
Message-ID: <92997.rc453842572@nixpkgs.nixlore.dev>
In-Reply-To: <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r453842572
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -15,15 +20,23 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libusb1
> -  ];
> +  ] ++ lib.optional cudaSupport cudatoolkit
> +    ++ lib.optional enablePython pythonPackages.python;

```suggestion
    ++ lib.optional enablePython python;
```
