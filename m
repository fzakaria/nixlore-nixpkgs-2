From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] r128gain: 1.0.3 -> 1.0.7
Date: Thu, 22 Jun 2023 12:44:48 +0000
Message-ID: <239196.patch.eda01063e717@nixpkgs.nixlore.dev>
In-Reply-To: <239196@nixpkgs.nixlore.dev>
References: <239196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239196/commits/eda01063e7173446b0fa4baf5c9fb2ee4063a612
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/r128gain/default.nix  |  4 +-
 .../audio/r128gain/ffmpeg-location.patch      | 58 ++++++++++---------
 2 files changed, 32 insertions(+), 30 deletions(-)

diff --git a/pkgs/applications/audio/r128gain/default.nix b/pkgs/applications/audio/r128gain/default.nix
index 8cf6871a76b4..698ddcb82af7 100644
--- a/pkgs/applications/audio/r128gain/default.nix
+++ b/pkgs/applications/audio/r128gain/default.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "r128gain";
-  version = "1.0.3";
+  version = "1.0.7";
 
   src = fetchFromGitHub {
     owner = "desbma";
     repo = "r128gain";
     rev = version;
-    sha256 = "0w2i2szajv1vcmc96w0fczdr8xc28ijcf1gdg180f21gi6yh96sc";
+    sha256 = "sha256-JyKacDqjIKTNl2GjbJPkgbakF8HR4Jd4czAtOaemDH8=";
   };
 
   patches = [
diff --git a/pkgs/applications/audio/r128gain/ffmpeg-location.patch b/pkgs/applications/audio/r128gain/ffmpeg-location.patch
index c01f115c1d6d..53d755cdae41 100644
--- a/pkgs/applications/audio/r128gain/ffmpeg-location.patch
+++ b/pkgs/applications/audio/r128gain/ffmpeg-location.patch
@@ -1,29 +1,31 @@
---- i/r128gain/__init__.py
-+++ w/r128gain/__init__.py
-@@ -78,7 +78,7 @@ def get_ffmpeg_lib_versions(ffmpeg_path=None):
-   Example: 0x3040100 for FFmpeg 3.4.1
-   """
-   r = collections.OrderedDict()
--  cmd = (ffmpeg_path or "ffmpeg", "-version")
-+  cmd = (ffmpeg_path or "@ffmpeg@/bin/ffmpeg", "-version")
-   output = subprocess.run(cmd,
-                           check=True,
-                           stdout=subprocess.PIPE,
-@@ -156,7 +156,7 @@ def get_r128_loudness(audio_filepaths, *, calc_peak=True, enable_ffmpeg_threadin
-                                      os.devnull,
-                                      **additional_ffmpeg_args,
-                                      f="null").global_args("-hide_banner", "-nostats"),
--                       cmd=ffmpeg_path or "ffmpeg")
-+                       cmd=ffmpeg_path or "@ffmpeg@/bin/ffmpeg")
+diff --git a/r128gain/__init__.py b/r128gain/__init__.py
+index 79a5cbd..d8f13ba 100755
+--- a/r128gain/__init__.py
++++ b/r128gain/__init__.py
+@@ -86,7 +86,7 @@ def get_ffmpeg_lib_versions(ffmpeg_path: Optional[str] = None) -> Dict[str, int]
+     Example: 0x3040100 for FFmpeg 3.4.1
+     """
+     r = collections.OrderedDict()
+-    cmd = (ffmpeg_path or "ffmpeg", "-version")
++    cmd = (ffmpeg_path or "@ffmpeg@/bin/ffmpeg", "-version")
+     output_str = subprocess.run(cmd, check=True, stdout=subprocess.PIPE, universal_newlines=True).stdout
+     output_lines = output_str.splitlines()
+     lib_version_regex = re.compile(r"^\s*(lib[a-z]+)\s+([0-9]+).\s*([0-9]+).\s*([0-9]+)\s+")
+@@ -194,7 +194,7 @@ def get_r128_loudness(  # noqa: C901
+         ffmpeg.output(*output_streams, os.devnull, **additional_ffmpeg_args, f="null").global_args(
+             "-hide_banner", "-nostats"
+         ),
+-        cmd=ffmpeg_path or "ffmpeg",
++        cmd=ffmpeg_path or "@ffmpeg@/bin/ffmpeg",
+     )
  
-   # run
-   logger().debug(cmd_to_string(cmd))
-@@ -740,7 +740,7 @@ def cl_main():
-                           help="Maximum number of tracks to scan in parallel. If not specified, autodetect CPU count")
-   arg_parser.add_argument("-f",
-                           "--ffmpeg-path",
--                          default=shutil.which("ffmpeg"),
-+                          default="@ffmpeg@/bin/ffmpeg",
-                           help="""Full file path of ffmpeg executable (only needed if not in PATH).
-                                   If not specified, autodetect""")
-   arg_parser.add_argument("-d",
+     # run
+@@ -885,7 +885,7 @@ def cl_main() -> None:
+     arg_parser.add_argument(
+         "-f",
+         "--ffmpeg-path",
+-        default=shutil.which("ffmpeg"),
++        default="@ffmpeg@/bin/ffmpeg",
+         help="""Full file path of ffmpeg executable (only needed if not in PATH).
+                 If not specified, autodetect""",
+     )
