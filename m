From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wmic (substitute -bin)
Date: Fri, 29 Sep 2023 23:35:21 +0000
Message-ID: <257563.c1741582550@nixpkgs.nixlore.dev>
In-Reply-To: <257563@nixpkgs.nixlore.dev>
References: <257563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257563#issuecomment-1741582550
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I made a working derivation, however, I don't really know how to test it. I'll leave it here, if anyone wants to open a PR and maintain it:

```nix
{ lib
, stdenv
, fetchFromGitHub
, fetchpatch

, cmake
, pkg-config
, perl

, gnutls
, libtasn1
, libidn2
, p11-kit
, zlib
, libunistring
, heimdal
, popt
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "openvas-smb";
  version = "22.5.3";

  src = fetchFromGitHub {
    owner = "greenbone";
    repo = "openvas-smb";
    rev = "refs/tags/v${finalAttrs.version}";
    hash = "sha256-mOzDRqaLEwmpIybG35KKjwbpLYNPK4B2wjANoyiYQbc=";
  };

  outputs = [ "out" "dev" "man" ];

  nativeBuildInputs = [
    cmake
    pkg-config
    perl
  ];

  patches = [
    (fetchpatch {
      name = "fix-missing-includes-path.patch";
      url = "https://git.alpinelinux.org/aports/plain/community/openvas-smb/fix-missing-includes-path.patch?id=ca03fab7136ee26819e5b9f16d255c3e65ad9917";
      hash = "sha256-xanMP3fHUsLbJD3u4pD7yltBv96fdVFHwGnLW6kRjS4=";
    })
  ];

  buildInputs = [
    gnutls
    libtasn1
    libidn2
    p11-kit
    libunistring
    zlib
    heimdal
    popt
  ];

  meta = {
    description = "SMB module for the OpenVAS Scanner";
    homepage = "https://github.com/greenbone/openvas-smb";
    license = lib.licenses.gpl2Only;
    mainProgram = "wmic";
    maintainers = with lib.maintainers; [ ];
    platforms = lib.platforms.unix;
  };
})
```
