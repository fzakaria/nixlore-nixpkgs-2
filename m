From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: texlive.combined.scheme-basic: dvilualatex.fmt is no longer reproducible
Date: Sat, 07 Jan 2023 10:35:32 +0000
Message-ID: <209449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209449
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A texlive.combined.scheme-basic --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A ...)
```
### Additional context

The file that is no longer reproducible is `/share/texmf-var/web2c/luatex/dvilualatex.fmt`

This is a regression introduced in 4527d89f4e3456582e8633337853ee8c3c355438 . It might be possible to fix it in a similar way as a41ae443f61d7ad3770a41ec27b121b5a8a19c8b, but it might be worth digging in to see if it can be fixed upstream first.

/cc @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209449
