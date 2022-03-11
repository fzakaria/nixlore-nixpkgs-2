From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Fri, 11 Mar 2022 16:51:12 +0000
Message-ID: <163588.rc824896647@nixpkgs.nixlore.dev>
In-Reply-To: <163588.patch.de6f14d3d855@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.patch.de6f14d3d855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r824896647
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pretend/default.nix b/pkgs/development/python-modules/pretend/default.nix
> @@ -1,19 +1,36 @@
> [...]
> +  format = "setuptools";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "c90eb810cde8ebb06dafcb8796f9a95228ce796531bc806e794c2f4649aa1b10";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitHub {

why not fetchPypi? pls add comment
