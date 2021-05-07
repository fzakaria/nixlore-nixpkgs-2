From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Fri, 07 May 2021 20:20:35 +0000
Message-ID: <121606.rc628489858@nixpkgs.nixlore.dev>
In-Reply-To: <121606.patch.2d90781e4d78@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.patch.2d90781e4d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r628489858
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -36,9 +36,22 @@ buildPythonPackage rec {
> [...]
>      repo = "qiskit-aer";
>      rev = version;
> -    hash = "sha256-CWF3ehLs0HBXnYH11r+2CQwIcxddAfQm3ulAf1agl/o=";
> +    hash = "sha256-7NWM7qpMQ3vA6p0dhEPnkBjsPMdhceYTYcAD4tsClf0=";
>    };
>  
> +  # The default check for the dl library will erroneously fail (and building with it w/ buildInputs = [... glibc ] fails too).
> +  # So we use the standard ${CMAKE_DL_LIBS}, which they should have used in the first place...

Can we file an upstream PR?
