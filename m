From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] draft: per-dso .so resolution cache on glibc
Date: Fri, 30 Dec 2022 00:07:10 +0000
Message-ID: <207893.c1367647707@nixpkgs.nixlore.dev>
In-Reply-To: <207893@nixpkgs.nixlore.dev>
References: <207893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207893#issuecomment-1367647707
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you show using readelf -x .secion-name to demonstrate the output.

readelf says:
```
Hex dump of section '.note.nixos.ldcache':
  0x0094a000 06000000 bb010000 b66ca863 4e69784f .........l.cNixO
  0x0094a010 53000000 6c696261 636c2e73 6f2e3100 S...libacl.so.1.
  0x0094a020 2f6e6978 2f73746f 72652f36 62383832 /nix/store/6b882
  0x0094a030 6a303163 6e327339 786a6673 78763434 j01cn2s9xjfsxv44
  0x0094a040 696d3470 6d346233 6a73722d 61636c2d im4pm4b3jsr-acl-
  0x0094a050 322e332e 312f6c69 622f6c69 6261636c 2.3.1/lib/libacl
  0x0094a060 2e736f2e 31006c69 62617474 722e736f .so.1.libattr.so
  0x0094a070 2e31002f 6e69782f 73746f72 652f7676 .1./nix/store/vv
  0x0094a080 30786e64 63306970 38336637 326e3068 0xndc0ip83f72n0h
  0x0094a090 7a30776c 63663367 386a6873 6a642d61 z0wlcf3g8jhsjd-a
  0x0094a0a0 7474722d 322e352e 312f6c69 622f6c69 ttr-2.5.1/lib/li
  0x0094a0b0 62617474 722e736f 2e31006c 6962632e battr.so.1.libc.
  0x0094a0c0 736f2e36 002f6e69 782f7374 6f72652f so.6./nix/store/
  0x0094a0d0 68736b37 317a3861 646d7667 796b6e37 hsk71z8admvgykn7
  0x0094a0e0 767a6a79 31316466 6e617239 66347231 vzjy11dfnar9f4r1
  0x0094a0f0 2d676c69 62632d32 2e33352d 3136332f -glibc-2.35-163/
  0x0094a100 6c69622f 6c696263 2e736f2e 36006c69 lib/libc.so.6.li
  0x0094a110 62637279 70746f2e 736f2e33 002f6e69 bcrypto.so.3./ni
  0x0094a120 782f7374 6f72652f 77736a70 3361326a x/store/wsjp3a2j
  0x0094a130 67623435 63703972 696e7031 7a387a6b gb45cp9rinp1z8zk
  0x0094a140 71776762 66666161 2d6f7065 6e73736c qwgbffaa-openssl
  0x0094a150 2d332e30 2e372f6c 69622f6c 69626372 -3.0.7/lib/libcr
  0x0094a160 7970746f 2e736f2e 33006c69 62676d70 ypto.so.3.libgmp
  0x0094a170 2e736f2e 3130002f 6e69782f 73746f72 .so.10./nix/stor
  0x0094a180 652f6e77 6c37707a 61666164 76616761 e/nwl7pzafadvaga
  0x0094a190 626b737a 36317267 33623363 7335386e bksz61rg3b3cs58n
  0x0094a1a0 39692d67 6d702d77 6974682d 6378782d 9i-gmp-with-cxx-
  0x0094a1b0 73746167 65342d36 2e322e31 2f6c6962 stage4-6.2.1/lib
  0x0094a1c0 2f6c6962 676d702e 736f2e31 30000000 /libgmp.so.10...
```
if this goes anywhere patchelf will get a nice formatter to read these.

> If we are willing to patch the dynamic loader (ldso) -- why even put all this information into the single executable and have to muck with patchelf?

(it's not just in the executable, it's in every DSO, but more importantly) because nixos relocates and relinks executables sometimes, eg to build stage1. adding info like this outside of patchelf which runs all the time anyway would duplicate a lot of effort into ld.bfd, ld.gold, lld, mold, ... while patchelf is not a great place to have this, it looks like it's the least bad place.
