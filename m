From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresml
Date: Sat, 22 Oct 2022 20:23:09 +0000
Message-ID: <197268.c1287904842@nixpkgs.nixlore.dev>
In-Reply-To: <197268@nixpkgs.nixlore.dev>
References: <197268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197268#issuecomment-1287904842
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dmlc-core is a simple package
```
{ config
, stdenv
, lib
, fetchFromGitHub
, cmake
, llvmPackages
}:

stdenv.mkDerivation rec {
  pname = "dmlc-core";
  version = "0.3";

  src = fetchFromGitHub {
    owner = "dmlc";
    repo = pname;
    rev = "v${version}";
    fetchSubmodules = true;
    sha256 = "sha256-JWrWFZ70Pq9YWkO40iGjbnhmjycgnI5KyB/4VAFefvk=";
  };

  nativeBuildInputs = [
    cmake
  ] ++ lib.optionals stdenv.isDarwin [
    llvmPackages.openmp
  ];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/lib
    cp -r ../include $out
    install -Dm755 libdmlc.a $out/lib/libdmlc.a
    runHook postInstall
  '';

  meta = with lib; {
    description = "A common bricks library for building scalable and portable distributed machine learning.";
    homepage = "https://github.com/dmlc/dmlc-core";
    license = licenses.asl20;
    platforms = platforms.unix;
    maintainers = with maintainers; [ happysalada ];
  };
}
```
