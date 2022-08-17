From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 14:18:32 +0000
Message-ID: <186975.c1218074333@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#issuecomment-1218074333
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some unknown reason, cross-compiling cannot be done on `aarch64-darwin` and `x86_64-darwin`. Nix sends me the following error message:
```
error: infinite recursion encountered
```
Should we restrict the supported OS to Linux only, or is this just a common problem when attempting to cross-build a Mac application from Linux?

Custom file used for testing
```nix
{ pkgs, ... }:

pkgs.pkgsCross.x86_64-darwin.dockerTools.buildLayeredImage {
  name = "test";
  tag = "0.0.1";
  contents = [ pkgs.pkgsCross.x86_64-darwin.hello ];

  created = "now";

  fromImage = pkgs.pkgsCross.x86_64-darwin.dockerTools.pullImage {
    imageName = "docker.io/library/busybox";
    imageDigest = "sha256:ef320ff10026a50cf5f0213d35537ce0041ac1d96e9b7800bafd8bc9eff6c693";
    sha256 = "sha256-9T6tP/xnZwaTH+qkbkVuXhCk+qZGE3WBY8T+Ug4qCmc=";
    finalImageName = "docker.io/library/busybox";
    finalImageTag = "stable-uclibc";
    #os = "linux";
    #arch ="arm";
    #variant = "v7";
  };

  config = {
    Env = [
      "DEBUG=false"
    ];

    WorkingDir = "/";

    Entrypoint = [ "/bin/hello" ];
  };
}
```
