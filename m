From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.icontract: enable deal test, python3Packages.pyschemes: fix python3.10 compatibility
Date: Mon, 29 Aug 2022 20:15:47 +0000
Message-ID: <188851.rc957756910@nixpkgs.nixlore.dev>
In-Reply-To: <188851.rc957746557@nixpkgs.nixlore.dev>
References: <188851@nixpkgs.nixlore.dev> <188851.rc957746557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188851#discussion_r957756910
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyschemes/default.nix b/pkgs/development/python-modules/pyschemes/default.nix
> @@ -1,24 +1,29 @@
> [...]
>      rev = "ca6483d13159ba65ba6fc2f77b90421c40f2bbf2";
>      hash = "sha256-PssucudvlE8mztwVme70+h+2hRW/ri9oV9IZayiZhdU=";
>    };
>  
> +  patches = [
> +    # Fix python 3.10 compatibility
> +    (fetchpatch {
> +      url = "https://patch-diff.githubusercontent.com/raw/spy16/pyschemes/pull/6.patch";

good point! Fixed.
