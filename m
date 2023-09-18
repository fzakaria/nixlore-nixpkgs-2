From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.onnx: switch to protobuf 4.x
Date: Mon, 18 Sep 2023 14:03:46 +0000
Message-ID: <255077.rc1328782338@nixpkgs.nixlore.dev>
In-Reply-To: <255077.rc1328647322@nixpkgs.nixlore.dev>
References: <255077@nixpkgs.nixlore.dev> <255077.rc1328647322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255077#discussion_r1328782338
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7510,7 +7510,9 @@ self: super: with self; {
>    onlykey-solo-python = callPackage ../development/python-modules/onlykey-solo-python { };
>  
>    onnx = callPackage ../development/python-modules/onnx {
> -    protobuf = protobuf3;
> +    abseil-cpp = pkgs.abseil-cpp.override {
> +      cxxStandard = "17";
> +    };

the default is already 17 on linux, but not on darwin (where stdenv.cc is the old clang by default). This is why it was building without trouble for you but required this for me (I tested on a darwin machine). I'm going to make the override just for darwin.
