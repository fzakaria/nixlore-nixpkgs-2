From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildCrystalPackage: enable strictDeps
Date: Tue, 10 May 2022 17:07:16 +0000
Message-ID: <172271.c1122654943@nixpkgs.nixlore.dev>
In-Reply-To: <172271@nixpkgs.nixlore.dev>
References: <172271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172271#issuecomment-1122654943
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/172271

1 package failed to build:
invidious

13 packages built:
ameba crystal crystal2nix crystal_1_0 crystal_1_1 icr kakoune-cr lucky-cli mint oq scry shards thicket

error: builder for '/nix/store/m647gyk2ccp9lnn68nd141knbwkdwjn7-boringssl-251b5169fd44345f455438312ec4e18ae07fd58c.drv' failed with exit code 1;
       last 10 log lines:
       > /build/boringssl-251b516/crypto/fipsmodule/sha/sha512.c: In function 'SHA512_256_Final':
       > /build/boringssl-251b516/crypto/fipsmodule/sha/sha512.c:164:10: error: 'SHA512_Final' accessing 64 bytes in a region of size 32 [-Werror=stringop-overflow=]
       >   164 |   return SHA512_Final(out, sha);
       >       |          ^~~~~~~~~~~~~~~~~~~~~~
       > /build/boringssl-251b516/crypto/fipsmodule/sha/sha512.c:164:10: note: referencing argument 1 of type 'uint8_t *' {aka 'unsigned char *'}
       > /build/boringssl-251b516/crypto/fipsmodule/sha/sha512.c:234:5: note: in a call to function 'SHA512_Final'
       >   234 | int SHA512_Final(uint8_t out[SHA512_DIGEST_LENGTH], SHA512_CTX *sha) {
       >       |     ^~~~~~~~~~~~
       > cc1: all warnings being treated as errors
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/m647gyk2ccp9lnn68nd141knbwkdwjn7-boringssl-251b5169fd44345f455438312ec4e18ae07fd58c.drv'.
error: 1 dependencies of derivation '/nix/store/ixmsigbcfhzlgq940gir621lp40vdjqp-lsquic-2.18.1.drv' failed to build
[1/9/24 built (1 failed), 62 copied (1164.6/1164.8 MiB), 163.9 MiB DL] building crystal-1.0.0 (buildPhase): CRYSTAL_CONFIG_LIBRARY_PATH="/nix/store/1vg3kqjsf0jrphyn5via4kyvjzx9yr4j-crystal-1.0.0-lib/crystal:/nix/store/7pr9w67qcqvw9asgxx
error: 1 dependencies of derivation '/nix/store/pl9mjc4h28d9rrk0mdpfa9m9d3lv03ci-invidious-unstable-2022-03-16.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jxcb96kpric476xk0lc01nbwm62ak668-review-shell.drv' failed to build
