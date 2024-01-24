From: "cpick" <cpick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Wed, 24 Jan 2024 16:54:18 +0000
Message-ID: <239384.c1908541775@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1908541775
X-GitHub-Login: cpick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issues:

* `keybase` [go package](https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175703967) with the original `apple_sdk_11_0` patch.  [Reply](https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1175805149) by @reckenrode:
> > I still got some other compile errors with this patch, any idea what's going wrong? Maybe some c compiler version need to be bumped?
> 
> That usually happens when you have a 10.12 stdenv trying to build something that is using frameworks from the 11.0 SDK.
> 
> I was able to get `cronosd` to build, but it was hacky. I didn’t have much luck with the provided nix stuff and didn’t want to sink a lot of time into it, so I installed `go_1_18`, `darwin.apple_sdk_11_0.stdenv.cc`, and `darwin.apple_sdk_11_0.MacOSX-SDK` from my branch into my profile and used that. I had to set `NIX_CFLAGS_COMPILE_x86_64_apple_darwin` and `NIX_LDFLAGS_x86_64_apple_darwin` to point to the SDK in my profile, but I was able to build by running `make`. Like I said, hacky. Hopefully that’s close-ish to what you were trying to do.

* `musescore` [Discourse](https://discourse.nixos.org/t/need-help-from-darwin-users-syntax-errors-in-library-frameworks-foundation-framework-headers/30467) issue about another build and [this GitHub reply](https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1636796929) also from @reckenrode:
> The issue is portaudio is propagating frameworks from the 10.12 SDK. Mixing frameworks from different SDK versions doesn’t work. It results in errors because the headers aren’t compatible. You need to override portaudio to use the 11.0 SDK.
> 
> ```nix
> let
>   # portaudio propagates Darwin frameworks. Rebuild it using the 11.0 stdenv from Qt and the 11.0 SDK frameworks.
>   portaudio' = if !stdenv.isDarwin
>     then portaudio
>     else portaudio.override {
>       inherit stdenv;
>       inherit (darwin.apple_sdk_11_0.frameworks) AudioUnit AudioToolbox CoreAudio CoreServices Carbon;
>     };
> in
> ```
And [this followup](https://github.com/NixOS/nixpkgs/pull/243298#issuecomment-1636845832):
> ... I thought Qt would provide an 11.0 SDK one, but it’s apparently still the default 10.12 SDK stdenv. Using the 11.0 SDK stdenv directly allows it to build for me. I apologize for not doing more testing (aside from confirming the expression for portaudio). Here’s a diff with the changes I made to get it to build for x86_64-darwin. ...

* This Fyrox [rust failure](https://github.com/ipetkov/crane/discussions/329#discussioncomment-5978373) seems quite similar.
This was fixed by https://github.com/NixOS/nixpkgs/pull/233815 which *looks* like it's fixing just this kind of issue for bindgen, but doesn't appear to have helped in this case (which may make sense since the bindgen crate is nowhere to be found in my [test repo's Cargo.lock](https://github.com/cpick/wezterm-build-error/blob/9763b9c47d18be3959d63d6128dbe9f5d53a5979/Cargo.lock), only cc and libc).

* `cargo-watch` [rust failure](https://github.com/NixOS/nixpkgs/issues/269660) which looks like it was solved by reverting back to SDK 10.12 (which I don't think is an option for WezTerm).


The above issues lead me to believe that there's *something* else in `rustPlatform.buildRustPackage` that's not setting `stdenv` correctly?

I suppose at the very least I'm learning more and more about Nix internals and macOS SDKs :/
