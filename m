From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncmpcpp fails to display non latin symbols
Date: Tue, 18 Jan 2022 13:16:01 +0000
Message-ID: <154690.c1015402169@nixpkgs.nixlore.dev>
In-Reply-To: <154690@nixpkgs.nixlore.dev>
References: <154690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154690#issuecomment-1015402169
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that makes sense actually. Using a nix-shell and setting the LOCALE_ARCHIVE environment variable actually fixes the issue here.
```nix
{ pkgs ? import <nixpkgs> { } }:
with pkgs; stdenv.mkDerivation {
  name = "shell";

  buildInputs = [
    ncmpcpp
  ];

  LOCALE_ARCHIVE = pkgs.lib.optionalString (buildPlatform.libc == "glibc") "${pkgs.glibcLocales}/lib/locale/locale-archive";
}
```
I wonder if there's a way to set this for the package when installed with nix-env?
