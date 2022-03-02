From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] soundfile: Fix build on aarch64-darwin
Date: Wed, 02 Mar 2022 14:11:04 +0000
Message-ID: <161668.rc817726987@nixpkgs.nixlore.dev>
In-Reply-To: <161668.rc817716746@nixpkgs.nixlore.dev>
References: <161668@nixpkgs.nixlore.dev> <161668.rc817716746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161668#discussion_r817726987
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/soundfile/default.nix b/pkgs/development/python-modules/soundfile/default.nix
> @@ -19,22 +19,28 @@ buildPythonPackage rec {
> [...]
> +  propagatedBuildInputs = [ numpy libsndfile cffi ];
> +  propagatedNativeBuildInputs = [ cffi ];
> +
> +  # Test fails on aarch64-darwin with `MemoryError`, 53 failed, 31 errors, see
> +  # https://github.com/bastibe/python-soundfile/issues/331
> +  doCheck = stdenv.system != "aarch64-darwin";
> +
> +  meta = {

Done
