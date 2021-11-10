From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Wed, 10 Nov 2021 19:38:16 +0000
Message-ID: <145257.rc746928357@nixpkgs.nixlore.dev>
In-Reply-To: <145257.patch.5ab365c2a90d@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.patch.5ab365c2a90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746928357
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -0,0 +1,92 @@
> +{ stdenv, lib, buildPythonPackage, buildPythonApplication, fetchFromGitHub
> +, pkg-config, cmake, setuptools
> +, rtl-sdr, soapysdr-with-plugins, csdr, direwolf
> +}:
> +
> +let
> +
> +  js8py = buildPythonPackage rec {

Is there a reason that this package is just defined in a "let"? This could be a separate package. Where is the `JS8Call` binary supposed to come from?
