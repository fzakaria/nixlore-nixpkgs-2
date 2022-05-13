From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastjsonschema: fix Darwin build
Date: Fri, 13 May 2022 14:27:10 +0000
Message-ID: <172865.rc872462290@nixpkgs.nixlore.dev>
In-Reply-To: <172865.patch.28fe7ec76c5c@nixpkgs.nixlore.dev>
References: <172865@nixpkgs.nixlore.dev> <172865.patch.28fe7ec76c5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172865#discussion_r872462290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastjsonschema/default.nix b/pkgs/development/python-modules/fastjsonschema/default.nix
> @@ -31,6 +31,8 @@ buildPythonPackage rec {
>      # these tests require network access
>      "remote ref"
>      "definitions"
> +  ] ++ lib.optionals stdenv.isDarwin [

stdenv is missing in inputs.
