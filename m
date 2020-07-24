From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nomad: add 0.12, multi-version support
Date: Fri, 24 Jul 2020 09:36:29 +0000
Message-ID: <93197.rc459951120@nixpkgs.nixlore.dev>
In-Reply-To: <93197.patch.3fa125ba769b@nixpkgs.nixlore.dev>
References: <93197@nixpkgs.nixlore.dev> <93197.patch.3fa125ba769b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93197#discussion_r459951120
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/0.12.nix b/pkgs/applications/networking/cluster/nomad/0.12.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:

This file looks identical to the 0.11 derivation, except for the version/hash. In such cases, it's common to factor out the derivation to a file `generic.nix`, which takes the version and hash as additional arguments. So, `generic.nix` could start along the lines of:

```nix
{ stdenv
, buildGoPackage
, fetchFromGitHub

, version
, sha256
}:

buildGoPackage rec {
  inherit version;

  pname = "nomad";
  rev = "v${version}";

  goPackagePath = "github.com/hashicorp/nomad";
  subPackages = [ "." ];

  src = fetchFromGitHub {
    inherit rev sha256;
    owner = "hashicorp";
    repo = pname;
  };

# ...
```

And then `0.12.nix` could be:

```nix
{ callPackage }:

callPackage ./generic.nix {
  version = "0.12.0";
  sha256 = "01y54f7cpk31dgqdyrp331qam0mq9kjsrzhszysz7mk08lq3d2w8";
}
```

Untested, but just to give the general idea.
