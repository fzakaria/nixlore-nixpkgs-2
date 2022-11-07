From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.amaranth: make compatible with newer setuptools
Date: Mon, 07 Nov 2022 15:22:24 +0000
Message-ID: <199974.rc1015555588@nixpkgs.nixlore.dev>
In-Reply-To: <199974.patch.9d1e84f7125d@nixpkgs.nixlore.dev>
References: <199974@nixpkgs.nixlore.dev> <199974.patch.9d1e84f7125d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199974#discussion_r1015555588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/amaranth/default.nix b/pkgs/development/python-modules/amaranth/default.nix
> @@ -31,6 +32,23 @@ buildPythonPackage rec {
> [...]
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-for-setuptools-64.0.2-preparation.patch";
> +      url = "https://github.com/amaranth-lang/amaranth/commit/64771a065a280fa683c1e6692383bec4f59f20fa.patch";
> +      hash = "sha256-Rsh9vVvUQj9nIcrsRirmR6XwFrfZ2VMaYJ4RCQ8sBE0=";
> +      # This commit removes support for Python 3.6, which is unnecessary to fix
> +      # the build when using new setuptools. Include only one file, which has a
> +      # harmless comment change so that the subsequent patch applies cleanly.

You don't need to write such a novel as a comment.
