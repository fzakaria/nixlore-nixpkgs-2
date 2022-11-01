From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 9.0.0 -> 10.0.1
Date: Tue, 01 Nov 2022 10:35:20 +0000
Message-ID: <198805.rc1010295616@nixpkgs.nixlore.dev>
In-Reply-To: <198805.rc1010062761@nixpkgs.nixlore.dev>
References: <198805@nixpkgs.nixlore.dev> <198805.rc1010062761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198805#discussion_r1010295616
X-GitHub-Login: cpcloud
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

> C++17 is the default standard of current stdenv.cc on linux and darwin.

Ah, great. I can clean some things up then.

> Also, the current https://github.com/NixOS/nixpkgs/pull/198236 contains a grpc bump that changes the abseil version to 202206.

I guess we should wait to merge this PR until the staging-next PR is merged then so that I can update here as needed.
