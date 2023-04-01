From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: black screen after resume from suspend
Date: Sat, 01 Apr 2023 06:39:23 +0000
Message-ID: <223690.c1492852476@nixpkgs.nixlore.dev>
In-Reply-To: <223690@nixpkgs.nixlore.dev>
References: <223690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223690#issuecomment-1492852476
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have an ancient desktop with an AMD dGPU (8GB VRAM) and a laptop with a ryzen 2 CPU (512M VRAM). I have experienced the black screen problem a lot on the laptop but only once or twice on the desktop.

I tried your memreserver with this package def - very hopeful that it does the trick because it’s annoying AF with the laptop.

{ lib
, stdenv
, fetchFromGitLab
, gigaBytes ? 9
}:

stdenv.mkDerivation rec {
  pname = "memreserver";
  version = "0.0.0.20200414";

  src = fetchFromGitLab {
    domain = "git.dolansoft.org";
    owner = "lorenz";
    repo = pname;
    rev = "094963f0a90a6b059240ecc6fff9aeb8213e64cc";
    hash = "sha256-wLHnOR+lgWFy0IdbQBKKA6HcMLejZHpfScNT9KDfSlw=";
  };

  postPatch = ''
    substituteInPlace Makefile \
      --replace /usr/local $out \
      --replace /etc $out/lib

    substituteInPlace main.c \
      --replace 'amount = 5' 'amount = ${toString gigaBytes}' \
      --replace ' 5G' ' ${toString gigaBytes}G'

    substituteInPlace memreserver.service \
      --replace /usr/local $out \
      --replace ' 5G' ' ${toString gigaBytes}G'
  '';

  preInstall = ''
    mkdir -p $out/{bin,lib/systemd/system}
  '';

  meta = with lib; {
    description = "Reserve memory for AMDGPU VRAM";
  };
}
