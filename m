From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Tue, 15 Nov 2022 10:08:40 +0000
Message-ID: <189977.rc1022592445@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014267479@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014267479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1022592445
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/wrapper/default.nix b/pkgs/development/compilers/swift/wrapper/default.nix
> @@ -0,0 +1,59 @@
> +{ lib
> +, stdenv
> +, swift
> +, wrapperParams ? swift._wrapperParams
> +, useSwiftDriver ? true, swift-driver

I think this is only useful if `swift-driver` is nullable, which in turn would only be useful if it was something a user has to explicitly inject in `callPackage`. In this case, `swift-driver` is always present, because it is already part of the swift scope.
