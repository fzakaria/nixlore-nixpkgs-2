From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbfeeder: init at 1.0.8
Date: Sat, 09 Jul 2022 09:07:03 +0000
Message-ID: <180697.c1179509612@nixpkgs.nixlore.dev>
In-Reply-To: <180697@nixpkgs.nixlore.dev>
References: <180697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180697#issuecomment-1179509612
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this is supposed to work on darwin as well, but doesn't compile at the moment. I don't have time for full debugging right now, but I wonder if it's worth adding the required bits:
```
diff --git pkgs/applications/radio/rbfeeder/default.nix pkgs/applications/radio/rbfeeder/default.nix
index e5baa192065..3cada25225f 100644
--- pkgs/applications/radio/rbfeeder/default.nix
+++ pkgs/applications/radio/rbfeeder/default.nix
@@ -12,6 +12,7 @@
 , libusb1
 , rtl-sdr
 , limesuite
+, DarwinTools
 }:

 stdenv.mkDerivation rec {
@@ -25,7 +26,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256:16s1ybz2r0fn92rdpwhlkcys0sgwjsfbqmkdccp7n2k7vzsi5y4j";
   };

-  nativeBuildInputs = [ pkg-config protobufc ];
+  nativeBuildInputs = [ pkg-config protobufc ] ++ lib.optionals stdenv.isDarwin [ DarwinTools ];

   buildInputs = [
     curl
diff --git pkgs/top-level/all-packages.nix pkgs/top-level/all-packages.nix
index 4041c784a1e..ee65980c655 100644
--- pkgs/top-level/all-packages.nix
+++ pkgs/top-level/all-packages.nix
@@ -10015,7 +10015,9 @@ with pkgs;

   ratt = callPackage ../applications/misc/ratt { };

-  rbfeeder = callPackage ../applications/radio/rbfeeder { };
+  rbfeeder = callPackage ../applications/radio/rbfeeder {
+    inherit (darwin) DarwinTools;
+  };

   rc = callPackage ../shells/rc { };

```
and marking it as broken on `isDarwin` instead of reducing platform to just linux. It would be a more honest description.
