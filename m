From: "Giang Nguyen" <giang.nghg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] jellyfish: init at 2.3.0
Date: Wed, 27 Oct 2021 01:59:03 +0000
Message-ID: <143066.patch.226154520867@nixpkgs.nixlore.dev>
In-Reply-To: <143066@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066/commits/22615452086797b7b6a5df8a3d83beff51db63d2
X-GitHub-Login: giang-nghg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fast multi-threaded k-mer counter, used in bioinformatics.
---
 .../science/biology/jellyfish/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/applications/science/biology/jellyfish/default.nix

diff --git a/pkgs/applications/science/biology/jellyfish/default.nix b/pkgs/applications/science/biology/jellyfish/default.nix
new file mode 100644
index 000000000000..322604768416
--- /dev/null
+++ b/pkgs/applications/science/biology/jellyfish/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, lib }:
+
+stdenv.mkDerivation rec {
+    pname = "jellyfish";
+    version = "2.3.0";
+
+    src = fetchurl {
+        url = "https://github.com/gmarcais/Jellyfish/releases/download/v${version}/${pname}-${version}.tar.gz";
+        sha256 = "e195b7cf7ba42a90e5e112c0ed27894cd7ac864476dc5fb45ab169f5b930ea5a";
+    };
+
+    meta = with lib; {
+        description = "A fast multi-threaded k-mer counter";
+        longDescription = ''
+            Jellyfish is a tool for fast, memory-efficient counting of k-mers in DNA. A k-mer is a substring of length k, and counting the occurrences of all such substrings is a central step in many analyses of DNA sequence. Jellyfish can count k-mers using an order of magnitude less memory and an order of magnitude faster than other k-mer counting packages by using an efficient encoding of a hash table and by exploiting the "compare-and-swap" CPU instruction to increase parallelism.
+
+            JELLYFISH is a command-line program that reads FASTA and multi-FASTA files containing DNA sequences. It outputs its k-mer counts in a binary format, which can be translated into a human-readable text format using the "jellyfish dump" command, or queried for specific k-mers with "jellyfish query". See the documentation for details.
+
+            If you use Jellyfish in your research, please cite:
+
+            Guillaume Marcais and Carl Kingsford, A fast, lock-free approach for efficient parallel counting of occurrences of k-mers. Bioinformatics (2011) 27(6): 764-770 (first published online January 7, 2011) doi:10.1093/bioinformatics/btr011
+        '';
+        branch = "master";
+        homepage = "https://github.com/gmarcais/Jellyfish";
+        downloadPage = "https://github.com/gmarcais/Jellyfish/releases";
+        changelog = "https://github.com/gmarcais/Jellyfish/blob/master/CHANGES";
+        license = with lib.licenses; [ bsd3 gpl3Only ];
+        maintainers = [ maintainers.giang ];
+        platforms = platforms.linux;
+    };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfe7a41c4b7e..66697bae74ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33497,4 +33497,6 @@ with pkgs;
   zthrottle = callPackage ../tools/misc/zthrottle { };
 
   zktree = callPackage ../applications/misc/zktree {};
+
+  jellyfish = callPackage ../applications/science/biology/jellyfish {};
 }
