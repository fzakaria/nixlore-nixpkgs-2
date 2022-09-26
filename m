From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nice to have: armv7l-linux binary GHC in 9.2 or 9.4 series
Date: Mon, 26 Sep 2022 16:12:53 +0000
Message-ID: <193058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193058
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #193037, we no longer have a 9.2.* bindist for `armv7l-linux`. This lengthens the bootstrap chain for `ghcHEAD` on that platform to `ghc8107BinaryMinimal` -> `ghc924` -> `ghcHEAD`. This is not too bad, since `ghcHEAD` is mostly maintained as a testing ground for the upcoming, hadrian-based GHC 9.6. It would be nice to sort it out until that release comes out, though.

There are three options:

1. Ideally, GHC HQ fixes their `armv7l-linux` CI runners and publishes a `armv7l-linux` bindist for a new release in the 9.2 or 9.4 series (9.6 would not really help, since thanks to hadrian self-bootstrapping has become less viable).
2. We restore `ghc922BinaryMinimal` and drop all platform support except `armv7l-linux`, using 9.2.4 to bootstrap in general, but 9.2.2 for armv7l. I'd accept such a PR today.
3. We look elsewhere for bindists. @amjoseph-nixpkgs looked into reusing Debian's GHC packages as bootstrap seeds for GHC, but to no avail so far. One hope I have is that hadrian requires to build a bindist as an intermediate build artifact (which causes us much annoyance in the GHC derivation) which is installable anywhere in theory. Maybe other distributions with wider official platform support can be bothered to publish these bindist artifacts which would be easier for us to reuse.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193058
