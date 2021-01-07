From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.geopy: unstable-2019-11-10 -> 2.1.0
Date: Thu, 07 Jan 2021 18:48:05 +0000
Message-ID: <108663.c756307720@nixpkgs.nixlore.dev>
In-Reply-To: <108663@nixpkgs.nixlore.dev>
References: <108663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108663#issuecomment-756307720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108663` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- python37Packages.geopy
- python38Packages.geopy
- python39Packages.geopy
```
diff --git a/pkgs/development/python-modules/geopy/default.nix b/pkgs/development/python-modules/geopy/default.nix
index 6976b080390..9c4e9c03d57 100644
--- a/pkgs/development/python-modules/geopy/default.nix
+++ b/pkgs/development/python-modules/geopy/default.nix
@@ -30,6 +30,8 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "--ignore test/geocoders/" ];
   pythonImportsCheck = [ "geopy" ];

+  __darwinAllowLocalNetworking = true;
+
   meta = with stdenv.lib; {
     homepage = "https://github.com/geopy/geopy";
     description = "Python Geocoding Toolbox";
```
