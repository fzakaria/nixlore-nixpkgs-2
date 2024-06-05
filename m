From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Wed, 05 Jun 2024 19:07:48 +0000
Message-ID: <239384.c2150767869@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2150767869
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think having a general way to override rustPlatform is better for future changes similar to this for other components unless overwriting the SDK is so involved that it needs a higher level function.

It actually is fairly involved. `overrideSDK` needs to walk all propagated inputs looking for SDK packages to replace them with the version for the requested SDK. If a package hides an input (commonly by referencing it directly in a hook), then `overrideSDK` has no way of knowing the dependency is there. That’s the problem with `rustPlatform`.

I don’t think ecosystem-specific workarounds (such as making `rustPlatform` overridable and play nicely with `overrideSDK`) are sustainable, which is why I want to try making Darwin behave (as part of the SDK refactor for 24.11) more like a native toolchain using `SDKROOT` to find the SDK in nixpkgs, but I need to land https://github.com/NixOS/nixpkgs/pull/307880 and https://github.com/NixOS/nixpkgs/pull/256590 first before I can start on that.
