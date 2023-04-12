From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Wed, 12 Apr 2023 14:47:21 +0000
Message-ID: <224090.c1505409620@nixpkgs.nixlore.dev>
In-Reply-To: <224090@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#issuecomment-1505409620
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the changes to wrapping, the FHS, and libraries, please consider my alternative approach over at #201027.

This PR makes use of `autoPatchelfHook` to patch SDK artifacts. My solution instead [wraps the `flutter` tool](https://github.com/NixOS/nixpkgs/blob/341fa709ffca3d4c850e64bbbaec5d2a93c234fb/pkgs/development/compilers/flutter/wrapper.nix#L93) to set appropriate path environment variables. Here is my reasoning supporting this method:

- To my understanding, there's no guarantee that all the libraries used for Linux desktop support will be present in the SDK at the time of patching. At any point, the `flutter` tool may decide to download or update libraries, breaking compilation and execution.
I think it will be more appropriate to build native binaries within Nixpkgs, rather than patch the binaries from the SDK. This is being done in #212328.
- For proper Linux desktop support, some environment variables such as `PATH` and `PKG_CONFIG_PATH` must be set. It makes sense to specify all the other build dependencies in the wrapper as well.

As for the differing wrapping methods, I have a [function](https://github.com/NixOS/nixpkgs/blob/341fa709ffca3d4c850e64bbbaec5d2a93c234fb/pkgs/development/compilers/flutter/sdk-symlink.nix) that builds a derivation composing a single modified `flutter` executable with an existing SDK directory.

- This allows arbitrary modifications to be made easily to the `flutter` executable, such as those made with `makeWrapper` or `buildFHSUserEnv`, in a composable manner. I use this to provide a raw "wrapped" version of the SDK, and then again after putting that wrapped executable in a FHS environment for compatibility with some of Flutter build tools. This ensures that the `flutter` executable is always inside a complete SDK, regardless of the environment at runtime.
- Modifying the `flutter` script directly, as I understand this PR does, is depending on factors we do not control, and is prone to breakage. What if the SDK later switches to a different scripting language, or a binary?

My PR also makes it very clear what is required only for Linux desktop support, and allows the feature to be disabled to reduce closure size.

I have last tested my PR with Flutter 3.7.3, and it works nicely. I am now attempting to add the new preloading functionality for support with 3.7.9+.
