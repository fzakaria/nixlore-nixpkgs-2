From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilog: 11.0 -> 12.0
Date: Sat, 06 May 2023 17:08:52 +0000
Message-ID: <229364.rc1186722554@nixpkgs.nixlore.dev>
In-Reply-To: <229364.rc1186720777@nixpkgs.nixlore.dev>
References: <229364@nixpkgs.nixlore.dev> <229364.rc1186720777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229364#discussion_r1186722554
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -1,62 +1,69 @@
> [...]
>    enableParallelBuilding = true;
>  
> -  nativeInstallCheckInputs = [ perl ];
> +  # NOTE(jleightcap): the `make check` target only runs a "Hello, World"-esque sanity check.
> +  # the tests in the doInstallCheck phase run a full regression test suite.
> +  # however, these tests currently fail upstream on aarch64
> +  # (see https://github.com/steveicarus/iverilog/issues/917)
> +  # so disable the full suite for now.

oh perfect, thanks for the tip! enabled when `!stdenv.isAarch64` since it seems purely like an arch issue and not OS.
