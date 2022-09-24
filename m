From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asciidoc: unreproducible a2x manpage
Date: Sat, 24 Sep 2022 07:50:22 +0000
Message-ID: <192726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192726
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

### Steps To Reproduce

    nix-build '<nixpkgs>' -A asciidoc --check --keep-failed

You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:

    nix-store --read-log $(nix-instantiate '<nixpkgs>' -A asciidoc)

### Additional context

The manpages embed the build date.

https://arnout.engelen.eu/nixos-iso-minimal-r13y/diff/8c63ca9a37ca0ee9f17373c951259dd8868e914227af5a4abe05c57cac4ac5be-8a1230a81afad3917aa5673016f91bac590a64f84f7219edafc4e7633d67c47b.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192726
