From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot coerce null to string (M1 Mac)
Date: Thu, 16 Feb 2023 23:51:08 +0000
Message-ID: <217856.c1441946159@nixpkgs.nixlore.dev>
In-Reply-To: <217856@nixpkgs.nixlore.dev>
References: <217856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217856#issuecomment-1441946159
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem on OpenBSD

```
nix-build -A hello
error: cannot coerce null to a string, at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:313:17
(use '--show-trace' to show detailed location information)
```

The trace

```
error: while evaluating the attribute 'src' of the derivation 'hello-2.12.1' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating the attribute 'mirrorsFile' of the derivation 'hello-2.12.1.tar.gz' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating the attribute 'stdenv' of the derivation 'mirrors-list' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating the attribute 'initialPath' of the derivation 'stdenv' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/default.nix:93:14:
while evaluating the attribute 'src' of the derivation 'xz-5.4.1' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'xz-5.4.1.tar.bz2' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating the attribute 'configureFlags' of the derivation 'curl-7.87.0' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating 'withFeatureAs' at /home/solene/dev/nixpkgs/lib/strings.nix:764:32, called from /home/solene/dev/nixpkgs/pkgs/tools/networking/curl/default.nix:116:8:
while evaluating 'optionalString' at /home/solene/dev/nixpkgs/lib/strings.nix:225:5, called from /home/solene/dev/nixpkgs/lib/strings.nix:764:64:
while evaluating the attribute 'buildInputs' of the derivation 'openssl-3.0.8' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating the attribute 'disallowedReferences' of the derivation 'perl-5.36.0' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating 'unsafeDerivationToUntrackedOutpath' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:178:40, called from undefined position:
while evaluating the attribute 'outPath' at /home/solene/dev/nixpkgs/lib/customisation.nix:222:7:
while evaluating the derivation attribute 'name' at /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:293:7:
while evaluating anonymous function at /home/solene/dev/nixpkgs/lib/strings.nix:1015:3, called from /home/solene/dev/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:310:9:
```
