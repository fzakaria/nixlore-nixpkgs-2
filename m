From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Tue, 01 Nov 2022 04:36:35 +0000
Message-ID: <198805.rc1010062761@nixpkgs.nixlore.dev>
In-Reply-To: <198805.r1162818147@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.r1162818147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1010062761
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19103,7 +19106,7 @@ with pkgs;
>    grpc = callPackage ../development/libraries/grpc {
>      # grpc builds with c++14 so abseil must also be built that way
>      abseil-cpp = abseil-cpp_202111.override {
> -      cxxStandard = "14";
> +      cxxStandard = "17";

C++17 is the default standard of current `stdenv.cc` on linux and darwin. Passing it explicitly changes the derivation and installs a copy of abseil that is identical to the default version under a new path. It's probably not an issue, but still a bit weird.

Also, the current [staging next PR](https://github.com/NixOS/nixpkgs/pull/198236) contains a grpc bump that changes the abseil version to `202206`.
