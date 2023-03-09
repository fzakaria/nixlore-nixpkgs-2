From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision: fix #217878; migrate to cudaPackages
Date: Thu, 09 Mar 2023 15:36:48 +0000
Message-ID: <218035.rc1131214914@nixpkgs.nixlore.dev>
In-Reply-To: <218035.rc1119483269@nixpkgs.nixlore.dev>
References: <218035@nixpkgs.nixlore.dev> <218035.rc1119483269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218035#discussion_r1131214914
X-GitHub-Login: ConnorBaker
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

Oh wow! I had wondered why I saw the two of them, but hadn't thought to ask. Will change!
