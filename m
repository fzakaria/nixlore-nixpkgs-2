From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustPackage` needs improving or replacing - abuse of fixed-output derivations, etc.
Date: Sat, 27 Feb 2021 16:21:21 +0000
Message-ID: <89563.c787097402@nixpkgs.nixlore.dev>
In-Reply-To: <89563@nixpkgs.nixlore.dev>
References: <89563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89563#issuecomment-787097402
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Author of crate2nix here.

While `crate2nix` pursued the quite nice general approach of `carnix` before, it is basically reimplementing larger parts of `cargo` with nix/bash/rust. Therefore, I have my doubts with this approach and do like approaches that let `cargo` do most of the heavy-lifting -- but they also have downsides.

Anyways, as things stand, debugging problems with `crate2nix` is quite time consuming -- probably something could be done to allow better debugging with existing nix means but I also think that nix and nixpkgs are not particularly nice to debug. Especially, that large pile of bash in stdenv seems very complicated.

Another point is that this break between `buildRustCrate` in nixpkgs and then the generator and more nix code in `crate2nix` makes things more difficult than it should -- since you need to coordinate changes (keeping crate2nix compatible with multiple `buildRustCrate` versions, keeping the at this time quite convoluted api of `buildRustCrate` stable). I think it would be nice if the code was all in one place.

When I use other generators in the nix ecosystem, they seem to be plagged by pretty much the same problems. Therefore, I was somewhat excited for recursive nix potentially allowing language specific build tools to drive the build and still cache "sub derivations".

@oxallca

I think your particular point is wrong but it might not matter. `crate2nix` will always have compatibility issues unless we put a lot of work into it.
