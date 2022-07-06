From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] apple_sdk_11_0: make available for use on x86_64-darwin
Date: Wed, 06 Jul 2022 23:49:43 +0000
Message-ID: <176661.c1176864082@nixpkgs.nixlore.dev>
In-Reply-To: <176661@nixpkgs.nixlore.dev>
References: <176661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176661#issuecomment-1176864082
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn I tried a PoC `pkgsApple.sdk_<version>`, but that didn’t work. It requires a lot of rebuilds, which broke in a few places (see my comments on [Matrix][1]). I also fear it would result in tons of extra packages built by Hydra that wouldn’t be used. Instead, I pushed a change that adds `callPackage` to the 11.0 SDK. I tested it with Go and `talosctl`, confirming they both worked. That’s saved for a separate PR though.

All `callPackage` does on Darwin is set up `xcbuild` with the new SDK and override `apple_sdk` and `stdenv` with the 11.0 SDK versions. On Linux, it should not change anything, so it would be good if someone with Linux could test it. I feel hopeful this should be it (or close to it).

[1]: https://matrix.to/#/#macos:nixos.org
