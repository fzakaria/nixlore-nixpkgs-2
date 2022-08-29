From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.icontract: enable deal test, python3Packages.pyschemes: fix python3.10 compatibility
Date: Mon, 29 Aug 2022 20:03:24 +0000
Message-ID: <188851.rc957746557@nixpkgs.nixlore.dev>
In-Reply-To: <188851.patch.ee27ae199e68@nixpkgs.nixlore.dev>
References: <188851@nixpkgs.nixlore.dev> <188851.patch.ee27ae199e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188851#discussion_r957746557
X-GitHub-Login: onny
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

It is better to reference the commit itself because the PR patch can change afterwards, so the better url would be `https://github.com/spy16/pyschemes/commit/23011128c6c22838d4fca9e00fd322a20bb566c4.patch`
