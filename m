From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Cleanup
Date: Mon, 02 Aug 2021 08:17:45 +0000
Message-ID: <132391.c890822924@nixpkgs.nixlore.dev>
In-Reply-To: <132391@nixpkgs.nixlore.dev>
References: <132391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132391#issuecomment-890822924
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: value is a string with context while a list was expected

       at /home/siraben/.cache/nixpkgs-review/pr-132391/nixpkgs/pkgs/development/compilers/ecl/default.nix:56:14:

           55|   postInstall = let
           56|     ldArgs = lib.strings.concatMapStringsSep " "
             |              ^
           57|       (l: ''--prefix NIX_LDFLAGS ' ' "-L${l.lib or l.out or l}/lib"'')

       … while evaluating the attribute 'postInstall' of the derivation 'ecl-21.2.1'

       at /home/siraben/.cache/nixpkgs-review/pr-132391/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:203:11:

          202|         // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          203|           name =
             |           ^
          204|             let

       … while querying the derivation named 'ecl-21.2.1'
https://github.com/NixOS/nixpkgs/pull/132391 failed to build
```
