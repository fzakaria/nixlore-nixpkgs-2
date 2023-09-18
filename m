From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Mon, 18 Sep 2023 12:21:58 +0000
Message-ID: <255077.rc1328641600@nixpkgs.nixlore.dev>
In-Reply-To: <255077.patch.8e89290b9fe2@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev> <255077.patch.8e89290b9fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#discussion_r1328641600
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx/default.nix b/pkgs/development/python-modules/onnx/default.nix
> @@ -61,6 +66,9 @@ in buildPythonPackage rec {
>        --replace 'include(googletest)' ""
>      substituteInPlace cmake/unittest.cmake \
>        --replace 'googletest)' ')'
> +
> +    substituteInPlace CMakeLists.txt \

Could you add a comment to say this is to match the C++ version used to compile abseil, and to say that Onnx 1.15 will have an option to set this with `-DCMAKE_CXX_STANDARD`
