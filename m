From: "Yang, Bo" <pop.atry@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add NIX_LD_SO_CACHE to unsecvars.h
Date: Sat, 12 Aug 2023 20:31:43 +0000
Message-ID: <248777.patch.ce3a7c33e492@nixpkgs.nixlore.dev>
In-Reply-To: <248777@nixpkgs.nixlore.dev>
References: <248777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248777/commits/ce3a7c33e4926936960fce0d2d87962d85925b2d
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/nix-ld-so-cache.patch           | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/libraries/glibc/nix-ld-so-cache.patch b/pkgs/development/libraries/glibc/nix-ld-so-cache.patch
index ce183ea77d3b..f70de4f9fa82 100644
--- a/pkgs/development/libraries/glibc/nix-ld-so-cache.patch
+++ b/pkgs/development/libraries/glibc/nix-ld-so-cache.patch
@@ -23,3 +23,16 @@ index 804bf232..fda973a3 100644
  					       PROT_READ);
  
        /* We can handle three different cache file formats here:
+
+diff --git a/sysdeps/generic/unsecvars.h b/sysdeps/generic/unsecvars.h
+index 804bf232..fda973a3 100644
+--- a/sysdeps/generic/unsecvars.h
++++ b/sysdeps/generic/unsecvars.h
+@@ -12,6 +12,7 @@
+   "LOCPATH\0"								      \
+   "MALLOC_TRACE\0"							      \
+   "NIS_PATH\0"								      \
++  "NIX_LD_SO_CACHE\0"							      \
+   "NLSPATH\0"								      \
+   "RESOLV_HOST_CONF\0"							      \
+   "RES_OPTIONS\0"							      \
