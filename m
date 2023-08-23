From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Wed, 23 Aug 2023 08:02:26 +0000
Message-ID: <239801.rc1302638054@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1302638054
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hddfancontrol/default.nix b/pkgs/tools/system/hddfancontrol/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, fetchpatch, python3Packages, fetchFromGitHub, hddtemp, hdparm, smartmontools }:
> +
> +let pythonPackages = python3Packages; in
> +
> +with { inherit (pythonPackages) buildPythonPackage; };
> +
> +buildPythonPackage rec {

Although I think you are free to do it this way (i.e. there are no rules saying you're not allowed to), it creates a lot of unnecessary abstraction. There are no cases of `pythonPackages` being anything else than `python3Packages`, and exposing `buildPythonPackage` to the lexical scope right before using it is also unnecessary.

```suggestion
python3Packages.buildPythonPackage rec {
```
