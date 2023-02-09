From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 09 Feb 2023 13:46:16 +0000
Message-ID: <152626.c1424215080@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1424215080
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is one of the most terrible bazel projects I have seen so far...

This is my escape hatch:

```
{ stdenv, fetchurl, autoPatchelfHook, lib }:
stdenv.mkDerivation rec {
  pname = "cockroachdb";
  version = "22.2.3";
  src = fetchurl {
    url = "https://binaries.cockroachdb.com/cockroach-v${version}.linux-amd64.tgz";
    sha256 = "sha256-CHuk4lYf6YQiOmcAcjkHuzL3PW/o55G99a5JjbKF4NY=";
  };
  buildInputs = [ stdenv.cc.cc ];
  nativeBuildInputs = [ autoPatchelfHook ];

  installPhase = ''
    install -D -m755 cockroach $out/bin/cockroach
    cp -r lib $out/lib
  '';
  meta = with lib; {
    homepage = "https://www.cockroachlabs.com";
    description = "A scalable, survivable, strongly-consistent SQL database";
    platforms = [ "x86_64-linux" ];
    maintainers = with maintainers; [ mic92 ];
  };
}
```
