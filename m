From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Repackage node2nix generated packages using buildNpmPackage
Date: Fri, 21 Jul 2023 17:34:21 +0000
Message-ID: <229475.c1646033356@nixpkgs.nixlore.dev>
In-Reply-To: <229475@nixpkgs.nixlore.dev>
References: <229475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229475#issuecomment-1646033356
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With `yarn`:
> 
>     * yaml-language-server
> 

Formatting doesn't work in current version of `nodePackages.yaml-language-server`. I think this is because prettier was updated to version 3.0.0 recently. It is added to yaml-language-server manually here:

https://github.com/NixOS/nixpkgs/blob/7c70396c1de0d0e588ff226b795d54459b135227/pkgs/development/node-packages/overrides.nix#L609-L615

but upstream uses version 2.6.7. I think the only way to fix it is to repackage it with `buildNpmPackage` so that it doesn't depend on `nodePackages.prettier`, but to a locked version.
