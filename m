From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] many python3Packages unbreak build on python 3.10
Date: Tue, 04 Jan 2022 21:20:21 +0000
Message-ID: <153432.rc778395871@nixpkgs.nixlore.dev>
In-Reply-To: <153432.patch.4ceec6c8bf09@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev> <153432.patch.4ceec6c8bf09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432#discussion_r778395871
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
> @@ -37,6 +37,13 @@ buildPythonPackage rec {
>      "fallback_when_no_hook_claims_it"
>    ];
>  
> +  disabledTestPaths = [
> +    # using deprecated pyopenssl features
> +    # https://github.com/python-trio/trio/issues/2000

Surely these can be conditionally disabled for >= 3.10?
