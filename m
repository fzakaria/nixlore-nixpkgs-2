From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: 2022.03.5 -> 2022.09.1
Date: Fri, 18 Nov 2022 17:17:02 +0000
Message-ID: <201735.rc1026686769@nixpkgs.nixlore.dev>
In-Reply-To: <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
References: <201735@nixpkgs.nixlore.dev> <201735.patch.af13f1dd9e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201735#discussion_r1026686769
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rdkit/default.nix b/pkgs/development/python-modules/rdkit/default.nix
> @@ -51,35 +51,35 @@ buildPythonPackage rec {
> [...]
> +
> +    mkdir External/AvalonTools/avalon
> +    ln -s ${external.avalon}/* External/AvalonTools/avalon
> +
> +    mkdir External/YAeHMOP/yaehmop
> +    ln -s ${external.yaehmop}/* External/YAeHMOP/yaehmop
>  
> -  sourceRoot = "source";

I didn't see a reason to modify `sourceRoot` (maybe obsolete?), so removed this and changed `unpackPhase` to unpack into `.`
