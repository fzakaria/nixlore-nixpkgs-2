From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anonymous NixOS modules (e.g. from flakes) cannot be disabled
Date: Sat, 18 Sep 2021 13:24:13 +0000
Message-ID: <114131.c922276146@nixpkgs.nixlore.dev>
In-Reply-To: <114131@nixpkgs.nixlore.dev>
References: <114131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114131#issuecomment-922276146
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`filterModules` does not convert all non-string elements. The cause is that since #49401 `eval-config.nix` passes `modulesPath` as a string, causing `filterModules` to always append `modulesPath` an extra time. You can fix it in your config by turning it back into a path like this. You should be able to add a path referencing a Flake's `nixosModules` to disabledModules.
```nix
{ config, pkgs, lib, modulesPath, ... }:

{
  imports = [
    "${modulesPath}/installer/sd-card/sd-image.nix"
  ];

  disabledModules = map (m: /. + "${modulesPath}/${m}") [
    "profiles/all-hardware.nix"
  ];
}
```
