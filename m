From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Fri, 01 Sep 2023 03:28:15 +0000
Message-ID: <242666.c1702104414@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1702104414
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The SDK used to build MoltenVK is not necessarily the same as the one used at runtime. It can be newer than the host system.

I had assumed we explicitly link it against our frameworks packaged in Nix but, looking at the outputs of `otool -L`, apparently the frameworks are impure; linked against `/System/Library/Frameworks/*.framework/`?! Is it supposed to be like that?

Host platform wouldn't mean much for frameworks then; it'd be more of an intermediate between build and host platform.

> That’s why I assume `targetPlatform` would be different because `buildPlatform` could be something like Linux1.

Build and target/host platform might be different at some point, yes but I don't see why host and target platform would be different except for special cases like building a x86_64-darwin to aarch64-darwin compiler and the likes.

> The problem is this has absolutely nothing to do with what you get from `darwin.apple_sdk`. Is it possible to splice the required SDK version when the derivation is evaluated (and is that a good idea), or should the SDK be accessed through an associated attribute like `stdenv.hostPlatform.apple_sdk`?

Doing that somehow doesn't feel right to me.

Perhaps the stdenv could do some magic here; taking the correct SDK out of `darwin` based on `hostPlatform.darwinSdkVersion`.
