From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Thu, 12 May 2022 15:39:57 +0000
Message-ID: <171959.rc871539369@nixpkgs.nixlore.dev>
In-Reply-To: <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.patch.fc03f7f6cad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r871539369
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -45,6 +47,7 @@ buildPythonPackage rec {
>  
>    PYARROW_BUILD_TYPE = "release";
>  
> +  PYARROW_WITH_CUDA = zero_or_one _arrow-cpp.cudaSupport;

Maybe let's not repeat this `zero_or_one` pattern

https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
> true is passed as the string 1, false and null are passed as an empty string
