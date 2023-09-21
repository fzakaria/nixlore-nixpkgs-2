From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.onnx: use c++14 on darwin
Date: Thu, 21 Sep 2023 00:32:22 +0000
Message-ID: <256118.rc1332308204@nixpkgs.nixlore.dev>
In-Reply-To: <256118.rc1332244995@nixpkgs.nixlore.dev>
References: <256118@nixpkgs.nixlore.dev> <256118.rc1332244995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256118#discussion_r1332308204
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7527,7 +7527,7 @@ self: super: with self; {
>      abseil-cpp = if stdenv.isLinux then
>          pkgs.abseil-cpp_202301
>        else
> -        pkgs.abseil-cpp_202301.override { cxxStandard = "17"; };
> +        pkgs.abseil-cpp_202301.override { cxxStandard = "14"; };

I am going to comment in the new PR, but in the original error I posted, I get warnings that default c++ is 11 on darwin actually.
https://github.com/onnx/onnx/issues/5579#issuecomment-1716179816
(after the new PR made by tobi, the default will be 14 though but I think we can keep the comment in the meanwhile.
