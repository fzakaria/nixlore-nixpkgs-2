From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: gccrs
Date: Mon, 07 Aug 2023 13:25:18 +0000
Message-ID: <237636.c1667854631@nixpkgs.nixlore.dev>
In-Reply-To: <237636@nixpkgs.nixlore.dev>
References: <237636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237636#issuecomment-1667854631
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A wip derivation with some progress

```nix
{ lib
, gccMultiStdenv
, fetchFromGitHub
, gmp
, mpfr
, libmpc
, flex
, bison
, autogen
, dejagnu
, stdenv
}:

gccMultiStdenv.mkDerivation rec {
  pname = "gccrs";
  version = "unstable-2023-08-03";

  src = fetchFromGitHub {
    owner = "Rust-GCC";
    repo = "gccrs";
    rev = "f7d937321b2426eba5dd5fd0d288967324256f04";
    hash = "sha256-2OSTe7CtfD1XEMt/UCs0eq7JGYFB6DfwhfL/g4WM4no=";
  };

  configureFlags = [
    "--disable-bootstrap"
    "--enable-multilib"
    "--enable-languages=rust"
    "--with-native-system-header-dir=${lib.getDev stdenv.cc.libc}/include"
  ];

  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-security";

  nativeBuildInputs = [
    gmp
    flex
    bison
    autogen
    dejagnu
  ];

  buildInputs = [
    mpfr
    libmpc
  ];

  meta = with lib; {
    description = "GCC Front-End for Rust";
    homepage = "https://github.com/Rust-GCC/gccrs";
    changelog = "https://github.com/Rust-GCC/gccrs/blob/${src.rev}/ChangeLog";
    license = with licenses; [ gpl2Only lgpl21Only gpl3Only ];
    maintainers = with maintainers; [ ];
  };
}
```
