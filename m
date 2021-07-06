From: "RealityAnomaly" <RealityAnomaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openenclave: init at 0.14.0
Date: Tue, 06 Jul 2021 12:47:03 +0000
Message-ID: <129388.rc664522183@nixpkgs.nixlore.dev>
In-Reply-To: <129388.rc664477761@nixpkgs.nixlore.dev>
References: <129388@nixpkgs.nixlore.dev> <129388.rc664477761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129388#discussion_r664522183
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openenclave/default.nix b/pkgs/development/libraries/openenclave/default.nix
> @@ -0,0 +1,113 @@
> +{ type }:
> +assert builtins.elem type [ "sgx" ];

This is a selector for the target we want to build OpenEnclave for. It can be built to target either Intel SGX or ARM TrustZone. In the future I want to add TrustZone support, however this currently only supports SGX, so I added an assertion to ensure that it is set to SGX.
