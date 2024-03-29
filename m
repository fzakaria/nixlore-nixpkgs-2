From: "tjkirch" <tjkirch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptouch-print: 1.4.3 -> 1.5
Date: Fri, 29 Mar 2024 05:02:53 +0000
Message-ID: <197981.c2026653752@nixpkgs.nixlore.dev>
In-Reply-To: <197981@nixpkgs.nixlore.dev>
References: <197981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197981#issuecomment-2026653752
X-GitHub-Login: tjkirch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that, with the following change to this PR, ptouch-print works on my system with a Brother PT-D410.  I was able to print labels.

```diff
--- ptouch-print.nix.orig       2024-03-28 22:00:01.769457581 -0700
+++ ptouch-print.nix    2024-03-28 21:35:34.768155011 -0700
@@ -4,22 +4,24 @@
 , cmake
 , gettext
 , gd
+, git
 , libusb1
 , pkg-config
 }:
 
 stdenv.mkDerivation {
   pname = "ptouch-print";
-  version = "1.5";
+  version = "unstable-2024-02-11";
 
   src = fetchgit {
     url = "https://git.familie-radermacher.ch/linux/ptouch-print.git";
-    rev = "e3c0073466ed99dbde9bbbcceea1c54f64967fc8";
-    sha256 = "sha256-Tn7sODj0NqLUAIHYwcR8BK63/EHMwwR5M9EkFHur0gY=";
+    rev = "8aaeecd84b619587dc3885dd4fea4b7310c82fd4";
+    sha256 = "sha256-IIq3SmMfsgwSYbgG1w/wrBnFtb6xdFK2lkK27Qqk6mw=";
   };
 
   nativeBuildInputs = [
     cmake
+    git
     pkg-config
   ];
 
```

I'm new to nix packaging, so I wasn't sure how to set the `version`.

@justinas Would you be willing to update this PR, or do you think it'd be better for me to open a new one?
