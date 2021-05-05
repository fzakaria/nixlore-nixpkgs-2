From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Wed, 05 May 2021 11:53:08 +0000
Message-ID: <121786.c832627095@nixpkgs.nixlore.dev>
In-Reply-To: <121786@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#issuecomment-832627095
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
{ lib, buildGoModule, fetchFromGitHub, nixosTests }:

let
  modifyTimestamp = version:
    let
      splitTS = builtins.elemAt (builtins.split "(.*)(T.*)" version) 1;
    in
    builtins.concatStringsSep "" [ (builtins.elemAt splitTS 0) (builtins.replaceStrings [ "-" ] [ ":" ] (builtins.elemAt splitTS 1)) ];
in
buildGoModule rec {
  pname = "minio";
  version = "2021-04-22T15-44-28Z";

  src = fetchFromGitHub {
    owner = "minio";
    repo = "minio";
    rev = "RELEASE.${version}";
    sha256 = "147a4vgf2hdpbndska443axzvxx56bmc0011m3cq4ca1vm783k8q";
  };

  vendorSha256 = "0qj1zab97q8s5gy7a304wqi832y8m083cnk8hllz8lz9yjcw6q92";

  doCheck = false;

  subPackages = [ "." ];

  patchPhase = ''
    sed -i "s/Version.*/Version = \"${modifyTimestamp version}\"/g" cmd/build-constants.go
    grep "Version." cmd/build-constants.go
    sed -i "s/ReleaseTag.*/ReleaseTag = \"RELEASE.${version}\"/g" cmd/build-constants.go
    sed -i "s/CommitID.*/CommitID = \"${src.rev}\"/g" cmd/build-constants.go
  '';

  # ...
}

```

I came up with this function but it's a bit ugly lol


`grep "Version." cmd/build-constants.go` result:
```
 * Licensed under the Apache License, Version = "2021-04-22T15:44:28Z"
        // Version = "2021-04-22T15:44:28Z"
        Version = "2021-04-22T15:44:28Z"
```
