From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Wed, 06 Jul 2022 05:43:27 +0000
Message-ID: <176661.c1175805149@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175805149
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still got some other compile errors with this patch, any idea what's going wrong? Maybe some c compiler version need to be bumped?

That usually happens when you have a 10.12 stdenv trying to build something that is using frameworks from the 11.0 SDK.

I was able to get `cronosd` to build, but it was hacky. I didn’t have much luck with the provided nix stuff and didn’t want to sink a lot of time into it, so I installed `go_1_18`, `darwin.apple_sdk_11_0.stdenv.cc`, and `darwin.apple_sdk_11_0.MacOSX-SDK` from my branch into my profile and used that. I had to set `NIX_CFLAGS_COMPILE_x86_64_apple_darwin` and `NIX_LDFLAGS_x86_64_apple_darwin` to point to the SDK in my profile, but I was able to build by running `make`. Like I said, hacky. Hopefully that’s close-ish to what you were trying to do.
