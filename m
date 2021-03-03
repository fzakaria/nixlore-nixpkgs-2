From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] home-assistant: disable tests getting stuck on aarch64
Date: Wed, 03 Mar 2021 21:21:45 +0000
Message-ID: <115016.patch.6ed2bd99376c@nixpkgs.nixlore.dev>
In-Reply-To: <115016@nixpkgs.nixlore.dev>
References: <115016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115016/commits/6ed2bd99376c7139cdca30a3073c42e720676e9f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index fa38b7678564..6a922094232f 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -331,6 +331,12 @@ in with py.pkgs; buildPythonApplication rec {
     # generic/test_camera.py: AssertionError: 500 == 200
     "test_fetching_without_verify_ssl"
     "test_fetching_url_with_verify_ssl"
+  ] ++ lib.optionals (stdenv.isAarch64) [
+    # tests getting stuck on aarch64
+    # components/stream/test_hls.py
+    "test_stream_ended"
+    # components/stream/test_recorder.py
+    "test_record_stream"
   ];
 
   preCheck = ''
