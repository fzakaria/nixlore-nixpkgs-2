From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.apache-beam: fix for dill 0.3.6
Date: Tue, 15 Nov 2022 08:50:17 +0000
Message-ID: <201004.rc1022501751@nixpkgs.nixlore.dev>
In-Reply-To: <201004.rc1022483681@nixpkgs.nixlore.dev>
References: <201004@nixpkgs.nixlore.dev> <201004.rc1022483681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201004#discussion_r1022501751
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -53,6 +54,15 @@ buildPythonPackage rec {
> [...]
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-for-dill-0.3.6.patch";
> +      url = "https://github.com/apache/beam/commit/7e014435b816015d21cc07f3f6c80809f3d8023d.patch";
> +      hash = "sha256-iUmnzrItTFM98w3mpadzrmtI3t0fucpSujAg/6qxCGk=";
> +      stripLen = 2;
> +    })

Good call. Done.
