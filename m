From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Thu, 25 Jun 2020 20:19:27 +0000
Message-ID: <91353.c649796410@nixpkgs.nixlore.dev>
In-Reply-To: <91353@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#issuecomment-649796410
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will greatly hurt the efforts of having the installation image be cross-compilable, until rust cross-compilation works as simply as `pkgsCross.aarch64-multiplatform.hello` does.
> 
> Being able to cross-compile the image is pretty important to get people started on some platforms. On armv7l, there is simply no cache, so it's the main option available here.
> 
> On aarch64, there is a cache, but sometimes you're stuck between a rock and a hard place. Let's take for example the Pine64 Pinebook Pro, where at first you needed a kernel with some additions (that were on the path to mainline). Without cross-compiling, it would have been extremely hard for some users to get started in a _trustful_ manner.
> 
> To help with this, [a simple enough expression](https://github.com/samueldr/wip-pinebook-pro) builds the base image, either natively or cross. No, using the community box is not a good solution, _it cannot be trusted_.
> 
> This is why I believe it's important that, for the installer images, we need to be mindful to not add additional hurdles for cross-compilation.
> 
> For the record, I'm totally fine with Rust, I'd even say I prefer Rust to many other alternatives. But any solution will have to cross-compile (or be trivial to disable, but that's a loss in functionality).
> 
> (I'm assuming the language selection is an implementation detail, and **not** a high level design choice.)

We put some effort into cross-compiling rust in the past, did it broke again? I can have a look at this. I can assure you for sure that the cross compiling story for rust is a lot saner than for perl. It is supported by cargo and since this is the defacto standard one does not have to fix every single package. We also enabled `strictDeps` in buildRustPackage: https://github.com/NixOS/nixpkgs/pull/82852
