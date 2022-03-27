From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: overriding haskellPackages.cairo in overlay can lead to infinite loops
Date: Sun, 27 Mar 2022 21:02:43 +0000
Message-ID: <166004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166004
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've been trying to override haskellPackages.cairo with an overlay (for ghc9.2 support)
```
          hfinal: hprev: 
          let 
            gk2hs-src = pkgs.fetchzip {
               url = "https://github.com/teto/gtk2hs/archive/298e46920d850b450d10ceddd432fdcc106a7df4.tar.gz";
               sha256 = "sha256-bWnP7MpV10N/TqQVvS3cfRr7RG7pAR0FqPgerpwfzX4=";
           };
           in {
          gtk2hs-buildtools = hnew.callCabal2nix "gtk2hs-buildtools" "${gtk2hs-src}/tools" {};
           cairo = hnew.callCabal2nix "cairo" "${gtk2hs-src}/cairo"  {};
}
```
and then enter my `nix develop` but this triggered an infinite loop. After investigating a bit , turned out that haskellPackages.cairo depends from cairo (pkgs/development/libraries/cairo/default.nix), my  now overriden haskell cairo was passed as a buildInput instead ofthe C library hence the infinite loop.

What I did instead was copy/paste the nixpkgs definition for gtk2hs-buildtools and make sure I was passing the correct cairo at each step. Solved it.


### Expected behavior
Not sure. I wanted to at least log it.


### Metadata

(unstable):
```
+  ❯ nix flake metadata nixpkgs
Resolved URL:  github:NixOS/nixpkgs/nixpkgs-unstable
Locked URL:    github:NixOS/nixpkgs/30d3d79b7d3607d56546dd2a6b49e156ba0ec634
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166004
