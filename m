From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] angr dependencies: 9.0.5739 -> 9.0.5903
Date: Sun, 28 Feb 2021 11:37:02 +0000
Message-ID: <114046.rc584282012@nixpkgs.nixlore.dev>
In-Reply-To: <114046.rc584162973@nixpkgs.nixlore.dev>
References: <114046@nixpkgs.nixlore.dev> <114046.rc584162973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114046#discussion_r584282012
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
> @@ -35,5 +36,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/angr/pyvex";
>      license = with licenses; [ bsd2 gpl3Plus lgpl3Plus ];
>      maintainers = with maintainers; [ fab ];
> +    # ERROR: pyvex-X-py3-none-manylinux1_aarch64.whl is not a supported wheel on this platform.
> +    broken = stdenv.isAarch64;

I'm no expert on building with `manylinux1` or `manylinux2014`. Thus, I don't really know where to start debugging this issue.
