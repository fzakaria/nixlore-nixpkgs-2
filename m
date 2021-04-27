From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd: 1.8.6 -> 2.0.1
Date: Tue, 27 Apr 2021 12:33:03 +0000
Message-ID: <120049.rc621162980@nixpkgs.nixlore.dev>
In-Reply-To: <120049.rc619910250@nixpkgs.nixlore.dev>
References: <120049@nixpkgs.nixlore.dev> <120049.rc619910250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120049#discussion_r621162980
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/argocd/default.nix b/pkgs/applications/networking/cluster/argocd/default.nix
> @@ -1,40 +1,67 @@
> [...]
> +      "-X ${package_url}.version=${version}"
> +      "-X ${package_url}.buildDate=unknown"
> +      "-X ${package_url}.gitCommit=${commit}"
> +      "-X ${package_url}.gitTag=${tag}"
> +      "-X ${package_url}.gitTreeState=clean"
> +    ];
> +
> +  doCheck = false; # If enabled errors as: https://gist.github.com/superherointj/fe06eeba58ed19b5569cef495b18697c

It worked until new error: `missing "ks" executable file not found in $PATH`
Ksonnet (https://github.com/ksonnet/ksonnet) is missing in nixpkgs.
https://termbin.com/0lrq

My attempt to package Ksonnet:
```
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
  pname = "ksonnet";
  version = "0.13.1";

  src = fetchFromGitHub {
    owner = "ksonnet";
    repo = "ksonnet";
    rev = "v${version}";
    sha256 = "sha256-Y1/4FKrFlAty7jelXeiAZnbcb6/7PhE7iXfDn3SCeZE=";
  };

  vendorSha256 = null;

  buildFlagsArray =
    [
      "-ldflags="
      "-s -w"
      "-X main.version=${version}"
    ];
}

```
Failed with:
```
Building subPackage .
go: cannot find main module, but found Gopkg.lock in /build/source
        to create a module there, run:
        go mod init

```
Tried: `dep2nix -i Gopkg.lock -o deps.nix` but it failed on unavailable dependency: https://github.com/heptio/validate

Maintaining a deprecated package is tricky. I suggest we keep the tests disabled until upstream moves on from deprecated dependencies for test.
