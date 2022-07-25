From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soapyrtlsdr: Fix build on Darwin
Date: Mon, 25 Jul 2022 01:44:09 +0000
Message-ID: <182763.rc928352231@nixpkgs.nixlore.dev>
In-Reply-To: <182763.patch.47e3779370c3@nixpkgs.nixlore.dev>
References: <182763@nixpkgs.nixlore.dev> <182763.patch.47e3779370c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182763#discussion_r928352231
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/soapyrtlsdr/default.nix b/pkgs/applications/radio/soapyrtlsdr/default.nix
> @@ -1,9 +1,9 @@
>  { lib, stdenv, fetchFromGitHub, cmake, pkg-config
> -, rtl-sdr, soapysdr
> +, rtl-sdr, soapysdr, darwin

The policy is to include the frameworks in the arguments directly and inherit them in `top-level/all-packages.nix`. You'll find a few examples there.
