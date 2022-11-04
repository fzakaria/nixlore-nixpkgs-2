From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Fri, 04 Nov 2022 17:13:59 +0000
Message-ID: <189977.rc1014280334@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.72ba29367503@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.72ba29367503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014280334
X-GitHub-Login: toonn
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
> +}:
> +
> +stdenv.mkDerivation (wrapperParams // {

Is there a reason why the order isn't flipped? Superficially it would seem useful if the argument could be leveraged to override some of the behavior.
