From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.onnx: use c++14 on darwin
Date: Wed, 20 Sep 2023 22:34:25 +0000
Message-ID: <256118.rc1332244995@nixpkgs.nixlore.dev>
In-Reply-To: <256118.patch.561c89201fcd@nixpkgs.nixlore.dev>
References: <256118@nixpkgs.nixlore.dev> <256118.patch.561c89201fcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256118#discussion_r1332244995
X-GitHub-Login: acairncross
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

While we're here, the comment above "on darwin clang is on an old version so c++ defaults to 11" should say clang defaults to 14, right? https://github.com/NixOS/nixpkgs/pull/255844#issuecomment-1724533763
