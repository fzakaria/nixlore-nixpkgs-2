From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.tensorflow: apply an extra patch for protobuf unvendoing
Date: Tue, 14 Dec 2021 16:00:15 +0000
Message-ID: <150729.patch.406c65c7ae14@nixpkgs.nixlore.dev>
In-Reply-To: <150729@nixpkgs.nixlore.dev>
References: <150729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150729/commits/406c65c7ae14bf0248aad4569cf14d41aff57050
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow/default.nix     |  3 +++
 .../system-protobuf_SetTotalBytesLimit.patch  | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/tensorflow/system-protobuf_SetTotalBytesLimit.patch

diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 5a80f3abcb97..ae30ece09f23 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -126,6 +126,9 @@ let
       ./workspace.patch
       # Patch the sources to compile with protobuf >= 3.16.
       ./system-protobuf.patch
+      # Avoid using a deprecated method that was removed
+      # https://github.com/protocolbuffers/protobuf/blob/66dc42d891a4fc8e9190c524fd67961688a37bbe/src/google/protobuf/io/coded_stream.h#L387-L39
+      ./system-protobuf_SetTotalBytesLimit.patch
     ];
 
     # On update, it can be useful to steal the changes from gentoo
diff --git a/pkgs/development/python-modules/tensorflow/system-protobuf_SetTotalBytesLimit.patch b/pkgs/development/python-modules/tensorflow/system-protobuf_SetTotalBytesLimit.patch
new file mode 100644
index 000000000000..b7f5563f0cb5
--- /dev/null
+++ b/pkgs/development/python-modules/tensorflow/system-protobuf_SetTotalBytesLimit.patch
@@ -0,0 +1,21 @@
+diff -ru a/tensorflow/core/distributed_runtime/tensor_coding.cc b/tensorflow/core/distributed_runtime/tensor_coding.cc
+--- a/tensorflow/core/distributed_runtime/tensor_coding.cc	2021-12-19 19:12:25.000000000 -0500
++++ b/tensorflow/core/distributed_runtime/tensor_coding.cc	2021-12-20 16:10:32.000000000 -0500
+@@ -82,7 +82,7 @@
+ Status TensorResponse::ParseFrom(Source* source) {
+   if (!on_host_) {
+     protobuf::io::CodedInputStream input(source->contents());
+-    input.SetTotalBytesLimit(INT_MAX, INT_MAX);  // Unlimited
++    input.SetTotalBytesLimit(INT_MAX);  // Unlimited
+ 
+     // Pre-parse into local storage, then delegate to device.
+     if (!meta_.ParseFromCodedStream(&input) || !input.ConsumedEntireMessage()) {
+@@ -218,7 +218,7 @@
+ 
+ bool TensorResponse::ParseFast(Source* source) {
+   protobuf::io::CodedInputStream input(source->contents());
+-  input.SetTotalBytesLimit(INT_MAX, INT_MAX);  // Unlimited
++  input.SetTotalBytesLimit(INT_MAX);  // Unlimited
+   while (true) {
+     auto p = input.ReadTagWithCutoff(127);
+     int tag = GetTagFieldNumber(p.first);
