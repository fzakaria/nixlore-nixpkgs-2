From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.dnspython: 2.2.1 -> 2.3.0
Date: Tue, 31 Jan 2023 15:35:54 +0000
Message-ID: <213580.c1410601249@nixpkgs.nixlore.dev>
In-Reply-To: <213580@nixpkgs.nixlore.dev>
References: <213580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213580#issuecomment-1410601249
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd suggest adding
```
index e653bda8caa..0a7c6fa01d2 100644
--- a/pkgs/development/python-modules/eventlet/default.nix
+++ b/pkgs/development/python-modules/eventlet/default.nix
@@ -15,14 +15,14 @@

 buildPythonPackage rec {
   pname = "eventlet";
-  version = "0.33.1";
+  version = "0.33.3";
   format = "setuptools";

   src = fetchFromGitHub {
     owner = "eventlet";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-8tIvvTTCcIG56VaPZMhdzAKnFRsYV3YC9xcf47nh838=";
+    hash = "sha256-iSSEZgPkK7RrZfU11z7hUk+JbFsCPH/SD16e+/f6TFU=";
   };

   propagatedBuildInputs = [
```

to this PR, since `eventlet` 0.33.3 has some fixups for `dnspython` 2.3.0 and many packages depend on it.
