From: "tdillenburg" <tdillenburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocamlPackages.cpdf hash mismatch
Date: Tue, 01 Feb 2022 09:43:04 +0000
Message-ID: <157502.c1026649200@nixpkgs.nixlore.dev>
In-Reply-To: <157502@nixpkgs.nixlore.dev>
References: <157502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157502#issuecomment-1026649200
X-GitHub-Login: tdillenburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what is causing the error. Maybe this [line](https://github.com/NixOS/nixpkgs/blob/0e4c2ff9b9fc017425df352d785efcd5d57aa4ee/pkgs/development/ocaml-modules/cpdf/default.nix#L16) sha256 = "sha256:0ps6d78i5mp1gcigxfp9rxmjr1k00nkr37vllhr0rdyph97w41s1"; shouldn't have "sha256:" in it.

`nix-prefetch-git https://github.com/johnwhitington/cpdf-source` gives me this info:

```sh
{
  "url": "https://github.com/johnwhitington/cpdf-source",
  "rev": "1f9d45a8be6db07b9ff9e5cdfc5768cbee21ed3b",
  "date": "2022-01-31T14:10:31+00:00",
  "path": "/nix/store/lg89qcvdx5zkfw58wz4bddqzwng206jj-cpdf-source",
  "sha256": "0x07qdp65vrf0kz2f56n9s0f9lfjrkby449vchg5f6hwhhg9anj4",
  "fetchLFS": false,
  "fetchSubmodules": false,
  "deepClone": false,
  "leaveDotGit": false
}
```

As a workarround, I manage to add the package by overriding `fetchFromGitHub`. In `home.nix` it looks like this:

```nix
{ config, pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    (ocamlPackages.cpdf.overrideAttrs (oldAttrs: rec {
      src = fetchFromGitHub {
        owner = "johnwhitington";
        repo = "cpdf-source";
        rev = "1f9d45a8be6db07b9ff9e5cdfc5768cbee21ed3b";
        sha256 = "0x07qdp65vrf0kz2f56n9s0f9lfjrkby449vchg5f6hwhhg9anj4";
      };
    }))
  ]
}
```
