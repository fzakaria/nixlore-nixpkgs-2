From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ibis-framework: disable tests broken by pyarrow13
Date: Thu, 31 Aug 2023 19:24:26 +0000
Message-ID: <252624.patch.7964e8a38c95@nixpkgs.nixlore.dev>
In-Reply-To: <252624@nixpkgs.nixlore.dev>
References: <252624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252624/commits/7964e8a38c95d4ad2c4ec9bbb28508c8442f1d4b
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix       | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 1c5b134ce1ae8..16274bc3f00df 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -130,6 +130,19 @@ buildPythonPackage rec {
     # tries to download duckdb extensions
     "--deselect=ibis/backends/duckdb/tests/test_register.py::test_register_sqlite"
     "--deselect=ibis/backends/duckdb/tests/test_register.py::test_read_sqlite"
+    # pyarrow13 is not supported yet.
+    "--deselect=ibis/backends/tests/test_temporal.py::test_date_truncate"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_integer_to_interval_timestamp"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_integer_to_interval_timestamp"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_interval_add_cast_column"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_integer_to_interval_timestamp"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_integer_to_interval_timestamp"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_integer_to_interval_timestamp"
+    "--deselect=ibis/backends/tests/test_temporal.py::test_integer_to_interval_timestamp"
+    "--deselect=ibis/backends/tests/test_timecontext.py::test_context_adjustment_filter_before_window"
+    "--deselect=ibis/backends/tests/test_timecontext.py::test_context_adjustment_window_udf"
+    "--deselect=ibis/backends/tests/test_timecontext.py::test_context_adjustment_window_udf"
+    "--deselect=ibis/backends/tests/test_aggregation.py::test_aggregate_grouped"
   ];
 
   # patch out tests that check formatting with black
