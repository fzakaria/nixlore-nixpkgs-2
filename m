From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Sun, 23 Jan 2022 03:01:58 +0000
Message-ID: <156027.rc790207933@nixpkgs.nixlore.dev>
In-Reply-To: <156027.patch.61642e8b0652@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.patch.61642e8b0652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r790207933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/default.nix b/pkgs/development/python-modules/pymc3/default.nix
> @@ -64,6 +64,9 @@ buildPythonPackage rec {
>    postInstall = "rm -rf $HOME";
>  
>    meta = {
> +    # several dependencies are not declared and in the end it requires theano-pymc3
> +    # instead of Theano. The former is currently not packaged.
> +    broken = true;

broken usually goes last in meta.
