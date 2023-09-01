From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: The future of SDKs on Darwin
Date: Fri, 01 Sep 2023 03:56:10 +0000
Message-ID: <242666.c1702120359@nixpkgs.nixlore.dev>
In-Reply-To: <242666@nixpkgs.nixlore.dev>
References: <242666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242666#issuecomment-1702120359
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had assumed we explicitly link it against our frameworks packaged in Nix but, looking at the outputs of `otool -L`, apparently the frameworks are impure; linked against `/System/Library/Frameworks/*.framework/`?! Is it supposed to be like that?

Yes. We link against stub frameworks, which point to the system frameworks but restrict the symbols to those available in that particular SDK version. Even the source-based SDKs still link against [stubs][1] for system frameworks other than for a handful that can be built from source.

> Host platform wouldn't mean much for frameworks then; it'd be more of an intermediate between build and host platform.
> 
> Build and target/host platform might be different at some point, yes but I don't see why host and target platform would be different except for special cases like building a x86_64-darwin to aarch64-darwin compiler and the likes.

That sounds more or less like the current situation with `darwinSdkVersion`, which I think is fine. I’ve been trying to steelman the cross-based approach suggested to suss out the details though I’m skeptical of it.

> Doing that somehow doesn't feel right to me.

The splicing or the attribute?

> Perhaps the stdenv could do some magic here; taking the correct SDK out of `darwin` based on `hostPlatform.darwinSdkVersion`.

How would that look in a derivation? Would they continue to use `darwin.apple_sdk` or some other mechanism to access the required frameworks?

[1]: https://github.com/NixOS/darwin-stubs
