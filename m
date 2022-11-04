From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] *: riscv fixes/changes
Date: Fri, 04 Nov 2022 15:07:01 +0000
Message-ID: <168826.rc1014140516@nixpkgs.nixlore.dev>
In-Reply-To: <168826.patch.b3851cdeb076@nixpkgs.nixlore.dev>
References: <168826@nixpkgs.nixlore.dev> <168826.patch.b3851cdeb076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168826#discussion_r1014140516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/default.nix b/pkgs/development/libraries/aws-sdk-cpp/default.nix
> @@ -87,6 +87,7 @@ stdenv.mkDerivation rec {
>  
>    # propagation is needed for Security.framework to be available when linking
>    propagatedBuildInputs = [ aws-crt-cpp ];
> +  LDFLAGS = lib.optionalString stdenv.hostPlatform.isRiscV "-latomic";

This is missing a short comment.
