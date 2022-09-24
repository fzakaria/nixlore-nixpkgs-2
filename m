From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.bootstrapped-pip: unreproducible vendored pyc
Date: Sat, 24 Sep 2022 07:58:54 +0000
Message-ID: <192728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192728
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

### Steps To Reproduce

    nix-build '<nixpkgs>' -A python3Packages.bootstrapped-pip --check --keep-failed

You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:

    nix-store --read-log $(nix-instantiate '<nixpkgs>' -A python3Packages.bootstrapped-pip)

### Additional context

Tested on e8a0af93710b18a99c9450301ea47403c3ebb238

https://arnout.engelen.eu/nixos-iso-minimal-r13y-bak2/diff/4a36df4e811067c93892ce2a9180e0d03fbf8fce0dee5cbf673c572c46fb945c-e92d419c5d63d62173b44c10301dcfc7dce60e1d5c63eee57231ee92c20e62e9.html

All single-character differences, swapping `d` and `f`.

I cannot reproduce the problem with `python311Packages.bootstrapped-pip`, so perhaps (like with #188978) we should simply wait until Python 3.11 is released and use that instead.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192728
