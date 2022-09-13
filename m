From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab-bin: add darwin support
Date: Tue, 13 Sep 2022 09:08:26 +0000
Message-ID: <189206.rc969355430@nixpkgs.nixlore.dev>
In-Reply-To: <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
References: <189206@nixpkgs.nixlore.dev> <189206.patch.34456529c9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189206#discussion_r969355430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scilab-bin/default.nix b/pkgs/applications/science/math/scilab-bin/default.nix
> @@ -1,100 +1,119 @@
> [...]
> -    url = "https://www.scilab.org/download/${version}/scilab-${version}.bin.linux-${architecture}.tar.gz";
> +    url =
> +      if stdenv.hostPlatform.system == "aarch64-darwin" then
> +        "https://www.utc.fr/~mottelet/scilab/download/${version}/scilab-${version}-accelerate-arm64.dmg"
> +      else if stdenv.hostPlatform.system == "x86_64-darwin" then
> +        "https://www.utc.fr/~mottelet/scilab/download/${version}/scilab-${version}-x86_64.dmg"
> +      else if stdenv.hostPlatform.system == "x86_64-linux" then
> +        "https://www.scilab.org/download/${version}/scilab-${version}.bin.linux-x86_64.tar.gz"

Can we fetch the donwload from one domain? Also please use an attr to select the download instead of an if else chain.
