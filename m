From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uamqp: re-introduce darwin-fixing patch
Date: Sun, 15 May 2022 12:55:06 +0000
Message-ID: <173026.rc873165455@nixpkgs.nixlore.dev>
In-Reply-To: <173026.rc873157460@nixpkgs.nixlore.dev>
References: <173026@nixpkgs.nixlore.dev> <173026.rc873157460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173026#discussion_r873165455
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uamqp/default.nix b/pkgs/development/python-modules/uamqp/default.nix
> @@ -23,6 +23,10 @@ buildPythonPackage rec {
>      sha256 = "sha256-guhfOMvddC4E+oOmvpeG8GsXEfqLcSHVdtj3w8fF2Vs=";
>    };
>  
> +  patches = lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

Because aarch64 fails _with_ it.
