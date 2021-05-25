From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update step certificates and cli
Date: Tue, 25 May 2021 15:43:26 +0000
Message-ID: <124347.r667997345@nixpkgs.nixlore.dev>
In-Reply-To: <124347@nixpkgs.nixlore.dev>
References: <124347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124347#pullrequestreview-667997345
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

What about the following?
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d186e8e27f0..a7d1c03cac7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3125,7 +3125,6 @@ in
 
   step-ca = callPackage ../tools/security/step-ca {
     inherit (darwin.apple_sdk.frameworks) PCSC;
-    buildGoModule = buildGo115Module;
   };
 
   step-cli = callPackage ../tools/security/step-cli { };
```

Edit: Other than that did some minimal testing with:
```
step certificate create foo foo.crt foo.key --profile root-ca
step ca init
step-ca ~/.step/config/ca.json
```
