From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 14:00:01 +0000
Message-ID: <256296.c1727794162@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1727794162
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're "making it work" by breaking the semantics of an existing working system for everyone. You're not building some prototype of some opt-in functionality. Again, why not do your step 1 by implementing a prototype of a metadata feature in Nix? In 30 seconds of thought here's an approach you could probably put together in a day or two:
> 
> 1. Add a field to the db for metadata, just an arbitrary string optionally associated with any store path
> 2. Add a new builtin `configurableDerivationStrict` that takes a set containing `{ meta, drvArgs }`, passes `drvArgs` to `derivationStrict`, and attaches `meta` to the .drv storepath
> 3. Have `mkDerivation` use `configurableDerivationStrict` if Nix supports it and there is metadata.

I'm not sure creating another type of derivation is the right approach here, given that this is a solved problem already as experimental feature in Nix for ~2 years.

Note that your suggestion breaks most likely the semantics of `.drv` files if I understand it correctly, for example for existing parsers.
