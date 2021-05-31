From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpg-tui: init
Date: Mon, 31 May 2021 19:39:55 +0000
Message-ID: <125122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125122
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have packaged [gpg-tui](https://github.com/orhun/gpg-tui) just for testing and it builds and the tests work. But currently I don't see any benefits for myself, using this program. I don't think it is a good idea to be the maintainer of a program that I am not using. So if you want to have this in nixpkgs, you can use my code here:

``` nix
{ lib
, stdenv
, fetchFromGitHub
, rustPlatform
, libgpgerror
, gpgme
, libxcb
, python3
}:
rustPlatform.buildRustPackage rec {
  pname = "gpg-tui";
  version = "0.1.5";

  src = fetchFromGitHub {
    owner = "orhun";
    repo = pname;
    rev = "v${version}";
    sha256 = "1hg8a1vxrkl2737dhb46ikzhnfz87zf9pvs370l9j8h7zz1mcq66";
  };

  cargoSha256 = "00azv55r4ldpr6gfn77ny9rzm3yqlpimvgzx2cwkwnhgmfcq2l1j";

  nativeBuildInputs = [
    libgpgerror
    gpgme
    python3
  ];

  buildInputs = [
    libxcb
  ];

  # FIXME: put the meta-stuff here
}
```
## Technical details
It worked with x86_64 NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/125122
