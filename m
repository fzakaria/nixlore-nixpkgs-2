From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] find-tarballs.nix: Avoid all passthru attrs
Date: Thu, 04 Nov 2021 14:35:26 +0000
Message-ID: <144607.c961067553@nixpkgs.nixlore.dev>
In-Reply-To: <144607@nixpkgs.nixlore.dev>
References: <144607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144607#issuecomment-961067553
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build nixos/release-combined.nix -A nixpkgs.tarball` fails with:
```
checking eval-release.nix
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
trace: warning: lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls.
trace: warning: lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
checking find-tarballs.nix
checking find-tarballs.nix
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: lib.crossLists is deprecated, use lib.cartesianProductOfSets instead
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
trace: warning: lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls.
trace: warning: lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: warning: lib.readPathsFromFile is deprecated, use a list instead
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
error: while evaluating anonymous function at /build/source/maintainers/scripts/find-tarballs.nix:6:1, called from undefined position:
error: while evaluating anonymous function at /build/source/maintainers/scripts/find-tarballs.nix:6:1, called from undefined position:
while evaluating 'operator' at /build/source/maintainers/scripts/find-tarballs.nix:27:16, called from undefined position:
while evaluating 'operator' at /build/source/maintainers/scripts/find-tarballs.nix:27:16, called from undefined position:
while evaluating 'immediateDependenciesOf' at /build/source/maintainers/scripts/find-tarballs.nix:39:29, called from /build/source/maintainers/scripts/find-tarballs.nix:27:44:
while evaluating 'immediateDependenciesOf' at /build/source/maintainers/scripts/find-tarballs.nix:39:29, called from /build/source/maintainers/scripts/find-tarballs.nix:27:44:
while evaluating 'mapAttrsToList' at /build/source/lib/attrsets.nix:258:23, called from /build/source/maintainers/scripts/find-tarballs.nix:40:18:
while evaluating 'mapAttrsToList' at /build/source/lib/attrsets.nix:258:23, called from /build/source/maintainers/scripts/find-tarballs.nix:40:18:
attribute 'passthru' missing, at /build/source/maintainers/scripts/find-tarballs.nix:40:108
attribute 'passthru' missing, at /build/source/maintainers/scripts/find-tarballs.nix:40:108
build times:
build times:
user time for the shell             0m0.000s
user time for the shell             0m0.000s
system time for the shell           0m0.000s
system time for the shell           0m0.000s
user time for all child processes   0m0.000s
user time for all child processes   0m0.000s
system time for all child processes 0m0.000s
system time for all child processes 0m0.000s
builder for '/nix/store/3p7794r6qaj9iq2w0vj3wfmphfjc2y9x-nixpkgs-tarball-21.11pre56789.gfedcba.drv' failed with exit code 1
error: build of '/nix/store/3p7794r6qaj9iq2w0vj3wfmphfjc2y9x-nixpkgs-tarball-21.11pre56789.gfedcba.drv' failed
```
