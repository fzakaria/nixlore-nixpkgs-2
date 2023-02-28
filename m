From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Tue, 28 Feb 2023 01:28:13 +0000
Message-ID: <218035.rc1119483269@nixpkgs.nixlore.dev>
In-Reply-To: <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.patch.ed00c38e0a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1119483269
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
> @@ -1,30 +1,41 @@
> [...]
> -in buildPythonPackage rec {
> -  pname = "torchvision";
> +
> +  name = "torchvision";
>    version = "0.14.1";
> +in
> +buildPythonPackage {
> +  inherit name version;

please use `pname` instead of `name`. `name` has been deprecated: https://github.com/NixOS/nixpkgs/issues/103997
