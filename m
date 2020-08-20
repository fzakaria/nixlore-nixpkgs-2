From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] buildRustPackage: support custom targets
Date: Thu, 20 Aug 2020 04:23:45 +0000
Message-ID: <95542.c677021237@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542#issuecomment-677021237
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Are you suggesting that the target JSON be stored in stdenv.hostPlatform.rustc?

Yup!

> I'd also like to note that the TOML code is only used for sysroot code (needed for building targets that rustc itself wasn't compiled for).

Ah, I didn't realize that. So it is TOML for sysroot, and JSON for everything else?

> Either way, based on crossing paths with the work you've done with Rust for custom targets, you seem to be much more experienced with this than I.

I'm really rusty with the details of target JSON etc, vs general idea / nixpkgs-specific stuff, so don't take me too seriously on the nitty-gritty! The basic ideas are:

 - Let's try to specify all target-config-like stuff from `stdenv.*Platform`. `platform.rustc` is directly inspired by `platform.gcc`.
   - Always better to have structured values than files and strings
   - Because `build.readFile ...derivation...` and `import ...derivation...` are prohibited for stuff Nixpkgs' hydra builds, let's try to avoid "baking" config to files until as late as possible.
 - Sysrooots are kinda evil, but definitely worth it for now until https://github.com/rust-lang/wg-cargo-std-aware wraps up.
     - Over time, with the work of that working group, standard library and even rustc itself should be built with `buildRustPackage` or `buildRustCrate` (or whatever the latest and great riff on those is).

You're doing great so far :), moving the config to `stdenv.hostPlatform` I don't think is a major deparature from what you've got.
