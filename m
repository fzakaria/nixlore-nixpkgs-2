From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Wed, 05 Oct 2022 13:39:53 +0000
Message-ID: <194310.c1268455742@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1268455742
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a little bit more of refactoring/cleaning up things to ensure the little details work (e.g. getting correct rpath if someone tries to use `curl-impersonate-ff-config` to link against the libcurl in the package or tries to run `nix run nixpkgs#curl-impersonate.curl-impersonate-ff`)

I think with that this is in good shape now that all 4 OfBorg builds pass, including the NixOS test which verifies TLS fingerprints from PCAPs against known browser signatures that passes on the Linux architectures


**One question I have**:

Is there a preference for attrs when doing passthru for the firefox/chrome derivations whether they are like (the current) `curl-impersonate.curl-impersonate-ff` or is something like `curl-impersonate.ff` preferable?

Or alternatively, should those inner passthru derivations be hoisted to the top-level package set with an `inherit (curl-impersonate) curl-impersonate-ff curl-impersonate-chrome;` in `all-packages.nix`?

Also thank you both for the reviews so far, I greatly appreciate them! :)
