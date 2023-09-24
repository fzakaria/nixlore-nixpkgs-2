From: "ktrinh-anduril" <ktrinh-anduril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/device-tree: Add more options to the module
Date: Sun, 24 Sep 2023 19:04:04 +0000
Message-ID: <251898.rc1335231426@nixpkgs.nixlore.dev>
In-Reply-To: <251898.rc1335215253@nixpkgs.nixlore.dev>
References: <251898@nixpkgs.nixlore.dev> <251898.rc1335215253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251898#discussion_r1335231426
X-GitHub-Login: ktrinh-anduril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -77,19 +77,6 @@ let
> [...]
> -    nativeBuildInputs = [ dtc ];
> -
> -    buildCommand = ''
> -      $CC -E -nostdinc -I${getDev cfg.kernelPackage}/lib/modules/${cfg.kernelPackage.modDirVersion}/source/scripts/dtc/include-prefixes -undef -D__DTS__ -x assembler-with-cpp ${f} | \
> -        dtc -I dts -O dtb -@ -o $out
> -    '';
> -  }) {};
> -

Gotcha, I will be more mindful in the future with my git commits.
