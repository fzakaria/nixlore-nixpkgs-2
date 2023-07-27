From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Thu, 27 Jul 2023 09:38:39 +0000
Message-ID: <232070.c1653260835@nixpkgs.nixlore.dev>
In-Reply-To: <232070@nixpkgs.nixlore.dev>
References: <232070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232070#issuecomment-1653260835
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If your main concern is ability to copy upstream Cargo.lock then its not an issue with `substituteAll` in `postPatch`
> 
> Just to check that I've understood correctly, are you suggesting having a `cargo-lock.patch` file containing some variables that get `substituteAll`ed out depending on the wasm-bindgen-cli version in nixpkgs?
> 
> I can give that a try, but at first glance it appears like more maintenance burden than keeping multiple wasm-bindgen-cli versions around. For example, lldap's `Cargo.lock` file appears to contain 5 crates that should be kept in sync (wasm-bindgen, wasm-bindgen-backend, wasm-bindgen-macro, wasm-bindgen-macro-support, and wasm-bindgen-shared). These all have the same version but different checksums, and so updating the variables to substitute would require looking up those 5 checksums on each wasm-bindgen-cli bump. Then the `cargo-lock.patch` would probably need to be recreated each time lldap gets updated because I wouldn't expect the old patch to apply to the new Cargo.lock. This is probably feasible as long as lldap is the only user of `wasm-bindgen-cli`, but I don't think it would scale very well.
> 
> In contrast, maintaining multiple versions of wasm-bindgen-cli just requires appending to the list of known hashes.


ok, I gave my approach a try and ... its a mess :-)  basically all wasm-bindgen-* crates need to be of a matching versions.

the only other advice I would have is, instead of having multiple `wasm-bindgen-cli` listed in `all-packages.nix,` only keep one, and  override `wasm-bindgen-cli` inside `lldap` derivation


motivation is, anything listed in all-packages.nix is top level attribute and it comes with certain expectations, eg when you remove things you need to list historical attributes in aliases.nix which will become very annoying,  especially since wasm-bindgen-cli get released fairly frequently
