From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.3->0.5.4 to support nix 2.9.0
Date: Tue, 31 May 2022 12:17:05 +0000
Message-ID: <175567.c1142057354@nixpkgs.nixlore.dev>
In-Reply-To: <175567@nixpkgs.nixlore.dev>
References: <175567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175567#issuecomment-1142057354
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know why ofborg doesn't like this in my package file? It builds on my machine.
> 
> ` cargoLock.lockFile = "${src}/Cargo.lock";`
> 
> Fail log: [gist.github.com/GrahamcOfBorg/6fb8a3bb2f56968b5610967bcf57e647](https://gist.github.com/GrahamcOfBorg/6fb8a3bb2f56968b5610967bcf57e647)
> 
> I did just change it to `cargoSha256` but I was hoping I could avoid having to deal with two hashes.

that is ifd(import-from-derivation) which isn't allowed in nixpkgs. if you want to use `cargoLock.lockFile` then you'd have to copy your `Cargo.lock` in to nixpkgs 

i use https://github.com/nix-community/naersk in my rust projects so i don't have to update the hash, if you want help with updating your project to use it then you can message me on matrix (username in my profile)
