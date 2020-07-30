From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: enable tapi support in cctools
Date: Thu, 30 Jul 2020 23:07:38 +0000
Message-ID: <93912.rc463319598@nixpkgs.nixlore.dev>
In-Reply-To: <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
References: <93912@nixpkgs.nixlore.dev> <93912.patch.630f5d30df42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93912#discussion_r463319598
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/libtapi/default.nix b/pkgs/os-specific/darwin/libtapi/default.nix
> @@ -9,22 +9,36 @@ stdenv.mkDerivation {
>      sha256 = "1a19h39a48agvnmal99n9j1fjadiqwib7hfzmn342wmgh9z3vk0g";
>    };
>  
> +  sourceRoot = "source/src/llvm";
> +
>    nativeBuildInputs = [ cmake python3 ];
> -  buildInputs = [ clang_6.cc ];

i can't remember why clang_6 was needed here - but if everything builds correctly it sounds good to remove
