From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow: 2.4.1 -> 2.5.0
Date: Wed, 16 Jun 2021 06:21:27 +0000
Message-ID: <125328.c862080324@nixpkgs.nixlore.dev>
In-Reply-To: <125328@nixpkgs.nixlore.dev>
References: <125328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125328#issuecomment-862080324
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workspace.patch:
```diff
diff --git a/tensorflow/workspace3.bzl b/tensorflow/workspace3.bzl
index 16f7176d..0c0038b6 100644
--- a/tensorflow/workspace3.bzl
+++ b/tensorflow/workspace3.bzl
@@ -3,6 +3,14 @@
 load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
 
 def workspace():
+
+    http_archive(
+        name = "io_bazel_rules_docker",
+        sha256 = "1698624e878b0607052ae6131aa216d45ebb63871ec497f26c67455b34119c80",
+        strip_prefix = "rules_docker-0.15.0",
+        urls = ["https://github.com/bazelbuild/rules_docker/releases/download/v0.15.0/rules_docker-v0.15.0.tar.gz"],
+    )
+
     http_archive(
         name = "io_bazel_rules_closure",
         sha256 = "5b00383d08dd71f28503736db0500b6fb4dda47489ff5fc6bed42557c07c6ba9",
```
