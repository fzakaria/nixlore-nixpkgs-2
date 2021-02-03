From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.4 -> 1.5
Date: Wed, 03 Feb 2021 09:39:29 +0000
Message-ID: <110830.c772371998@nixpkgs.nixlore.dev>
In-Reply-To: <110830@nixpkgs.nixlore.dev>
References: <110830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110830#issuecomment-772371998
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, they do! :-)

    $ nix-shell -I nixpkgs=https://github.com/iblech/nixpkgs/archive/patch-agdastdlib15.tar.gz -p 'agda.withPackages (lib.attrValues (lib.filterAttrs (name: value: (builtins.isAttrs value && builtins.hasAttr "isAgdaDerivation" value && value.isAgdaDerivation && !value.meta.broken)) agdaPackages))'
    unpacking 'https://github.com/iblech/nixpkgs/archive/patch-agdastdlib15.tar.gz'...
    [nix-shell:~] $

Edit: In other words, I believe this pull request is now fit for merging.
