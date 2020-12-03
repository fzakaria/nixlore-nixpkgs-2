From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 08:09:59 +0000
Message-ID: <105709.rc534877990@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534877990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +      --replace 'CXX = clang' "" \
> +      --replace 'LD = clang++' 'LD = $(CXX)' \
> +      --replace 'CXX = gcc' "" \
> +      --replace 'LD = gcc' 'LD = $(CXX)' \
> +      --replace 'ABCMKARGS = CC="$(CXX)" CXX="$(CXX)"' 'ABCMKARGS =' \
> +      --replace 'echo UNKNOWN' 'echo ${builtins.substring 0 10 src.rev}'
> +    substituteInPlace ./misc/yosys-config.in \
> +      --replace '/bin/bash' '${bash}/bin/bash'

maybe `patchShebangs ./misc/yosys-config.in`?
