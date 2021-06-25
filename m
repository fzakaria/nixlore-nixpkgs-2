From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: init at 0.4.0
Date: Fri, 25 Jun 2021 00:06:12 +0000
Message-ID: <128052.c868085746@nixpkgs.nixlore.dev>
In-Reply-To: <128052@nixpkgs.nixlore.dev>
References: <128052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128052#issuecomment-868085746
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the makefile is fine.
```nix
{ lib, fetchFromGitHub, buildGoModule, installShellFiles, makeWrapper, qemu }:

buildGoModule rec {
  pname = "lima";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "AkihiroSuda";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-vwAxVBy2SqghxJGscSZ1o1B8EMvQh1fz5CS1YG7Rq2g=";
  };

  vendorSha256 = "sha256-xM9LLh5c5QBrcIptdqiNNp1nU9GcdQvwrCnnyuXWYfE=";

  nativeBuildInputs = [ installShellFiles makeWrapper ];

  buildPhase = ''
    runHook preBuild
    make "VERSION=v${version}" binaries
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r _output/* $out
    wrapProgram $out/bin/limactl \
      --prefix PATH : ${lib.makeBinPath [ qemu ]}
    installShellCompletion --cmd limactl \
      --bash <($out/bin/limactl completion bash)
    runHook postInstall
  '';

  meta = with lib; {
    description = "Linux virtual machines";
    homepage = "https://github.com/AkihiroSuda/lima";
    license = licenses.asl20;
  };
}
```
