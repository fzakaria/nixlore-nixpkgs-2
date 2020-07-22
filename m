From: "brian-dawn" <brian-dawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: refactor to allow use of cuda, and prepare for python integration
Date: Wed, 22 Jul 2020 12:09:42 +0000
Message-ID: <92997.rc458744148@nixpkgs.nixlore.dev>
In-Reply-To: <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
References: <92997@nixpkgs.nixlore.dev> <92997.patch.7841a59a8bfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92997#discussion_r458744148
X-GitHub-Login: brian-dawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librealsense/default.nix b/pkgs/development/libraries/librealsense/default.nix
> @@ -15,6 +20,16 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libusb1
> +    gcc.cc.lib
> +  ] ++ lib.optional cudaSupport cudatoolkit
> +    ++ lib.optionals enablePython (with pythonPackages; [
> +      python
> +      wheel

Are wheel and setuptools still needed?
