From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luarocks-nix: bumped to pass args too
Date: Sun, 17 Oct 2021 21:56:47 +0000
Message-ID: <140801.c945201549@nixpkgs.nixlore.dev>
In-Reply-To: <140801@nixpkgs.nixlore.dev>
References: <140801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140801#issuecomment-945201549
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates luarocks-nix to generate packages via a scoped callPackage code like in the haskell ecosystem. It's cleaner as we dont need to rely on a `with self;`. 
It makes overriding some arguments a bit harder though, hence the new `overrideLuarocks` function. Some arguments have to be overriden this way since the generation of the luarocks config needs the info. If we had structured attributes, we could geneate that config via a hook (cleaner) but until then that should do the trick.

Once this is merged, I can finally work on automating neovim lua plugins packaging.
