From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss-engine
Date: Fri, 14 Oct 2022 22:37:28 +0000
Message-ID: <107298.c1279547147@nixpkgs.nixlore.dev>
In-Reply-To: <107298@nixpkgs.nixlore.dev>
References: <107298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107298#issuecomment-1279547147
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer @Binary-Eater

I got it to build like this:
```
{ stdenv, lib, fetchFromGitHub, autoreconfHook, autoconf-archive, pkg-config
, pandoc, doxygen
# Runtime
, openssl, tpm2-tss
# Check
, cmocka, expect, tpm2-tools, ibm-sw-tpm2, coreutils, iproute }:

let
  pname = "tpm2-tss-engine";
  version = "1.1.0";
in stdenv.mkDerivation {
  inherit pname version;

  src = fetchFromGitHub {
    owner = "tpm2-software";
    repo = pname;
    rev = "v${version}";
    sha256 = "1pwc38izkk50s73xzcca1l5h265lmh4hcgpfq8lmbv5grq2qdal8";
  };

  nativeBuildInputs =
    [ autoreconfHook autoconf-archive pkg-config doxygen pandoc ];
  buildInputs = [ openssl tpm2-tss ];
  checkInputs = [ cmocka expect tpm2-tools ibm-sw-tpm2 coreutils iproute ];

  postPatch = ''
    patchShebangs bootstrap
    patchShebangs test
  '';

  preAutoreconf = "./bootstrap";

  enableParallelBuilding = true;

  configureFlags = [
    "--with-enginesdir=${placeholder "out"}/lib/engines"
    "--enable-unit"
    # Integration tests disabled, as they rely on TPM2 support
    # "--enable-integration"
  ];

  doCheck = true;

  meta = {
    homepage = "https://github.com/tpm2-software/tpm2-tss-engine";
    description = "OpenSSL Engine for TPM2 devices";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    maintainers = [ lib.maintainers.terlar ];
  };
}
```

Unfortunately I didn't have a TPM2 device when I packaged it (January last year). So could perhaps have saved you some time. I remember it failed the integration tests, but I just re-ran them now on a device that has TPM2 and then the integration tests passed as well. After the build I can execute the binary. Not sure what more I need to verify.
