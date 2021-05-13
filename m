From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: logiops
Date: Thu, 13 May 2021 09:40:59 +0000
Message-ID: <122208.c840444771@nixpkgs.nixlore.dev>
In-Reply-To: <122208@nixpkgs.nixlore.dev>
References: <122208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122208#issuecomment-840444771
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm interested, too. I got a Logitec mouse last week and I've been trying to get this to build:
```nix
{ pkgs ? import <nixpkgs> {} }:

with pkgs; stdenv.mkDerivation rec {
  pname = "logiops";
  version = "0.2.3";
  src = fetchFromGitHub {
    owner = "PixlOne";
    repo = "logiops";
    rev = "v${version}";
    sha256 = "1wgv6m1kkxl0hppy8vmcj1237mr26ckfkaqznj1n6cy82vrgdznn";
  };
  nativeBuildInputs = [ cmake pkg-config ];
  buildInputs = [ libevdev libudev libconfig ];
}
```
is as far as I've gotten. When I try to build this it seems to compile just fine, but CMake tries to install the service file in a systemd directory, which isn't writeable. I don't know enough about how this ought to be handled to solve it myself.
