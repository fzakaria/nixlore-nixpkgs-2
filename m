From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Use new style recursive mkDerivation
Date: Wed, 04 May 2022 15:32:30 +0000
Message-ID: <171540.rc864981985@nixpkgs.nixlore.dev>
In-Reply-To: <171540.patch.95e27da19e70@nixpkgs.nixlore.dev>
References: <171540@nixpkgs.nixlore.dev> <171540.patch.95e27da19e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171540#discussion_r864981985
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
> @@ -1,13 +1,13 @@
>  { lib, stdenv, fetchFromGitHub, imake, gccmakedep, xlibsWrapper }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (final: {

https://github.com/NixOS/nixpkgs/pull/119942/files#diff-c032817f6a62e23767f4c7706e35eef36e8353aa5ba5d6f9bce8c6a8cc0db01dR53

` If only a one-argument function is written, the argument has the meaning of `previousAttrs`.`

you should use `finalAttrs: previousAttrs:`
