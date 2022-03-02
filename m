From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libvgm & co: init
Date: Wed, 02 Mar 2022 00:11:24 +0000
Message-ID: <147503.c1055995502@nixpkgs.nixlore.dev>
In-Reply-To: <147503@nixpkgs.nixlore.dev>
References: <147503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147503#issuecomment-1055995502
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the feedback. It looks like `pkgconf` is using `removeReferencesTo` in its `postFixup` phase to remove some unneeded references in its binaries & libraries. `removeReferencesTo` has a setup hook on aarch64-darwin which will redo the codesigning in the *`fixupPhase`*. If I had to guess, changing that `postFixup` to `preFixup` so the signing is done after the modifications might fix this crash. But this is abit out of the scope for this PR.

`pkgconf` is really only needed for a `pkgconf`-specific flag here (that doesn't even matter for us). Let's try to make it use `pkg-config` instead as a workaround.
