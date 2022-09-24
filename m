From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.Po4a.devdoc: embeds the build date in compressed manpages
Date: Sat, 24 Sep 2022 08:19:42 +0000
Message-ID: <192734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192734
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

### Steps To Reproduce

    nix-build '<nixpkgs>' -A perlPackages.Po4a.devdoc --check --keep-failed

You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:

    nix-store --read-log $(nix-instantiate '<nixpkgs>' -A perlPackages.Po4a.devdoc)

### Additional context

Tested on nixpkgs e8a0af93710b18a99c9450301ea47403c3ebb238

https://arnout.engelen.eu/nixos-iso-minimal-r13y/diff/b71b18ae6ceffd47e75710516825f6b3ded5a855ebf5c71fd76b7cb966a27e1a-68f1f2d8f82e79c0ab3ce472afbae344e8acb98214262ef11ffbff7829e1a0ff.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192734
