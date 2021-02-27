From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] angr dependencies: 9.0.5739 -> 9.0.5903
Date: Sat, 27 Feb 2021 17:27:16 +0000
Message-ID: <114046.rc584163052@nixpkgs.nixlore.dev>
In-Reply-To: <114046.patch.ddb855a66134@nixpkgs.nixlore.dev>
References: <114046@nixpkgs.nixlore.dev> <114046.patch.ddb855a66134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114046#discussion_r584163052
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ailment/default.nix b/pkgs/development/python-modules/ailment/default.nix
> @@ -28,5 +29,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/angr/ailment";
>      license = with licenses; [ bsd2 ];
>      maintainers = with maintainers; [ fab ];
> +    # pyyex is not available for aarch64
> +    broken = stdenv.isAarch64;

this isn't really needed since pyvex is already marked as unsupported
