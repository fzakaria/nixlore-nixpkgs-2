From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwufetch: 2.0 -> 2.1
Date: Mon, 13 Feb 2023 23:07:58 +0000
Message-ID: <216239.patch.11b98f7671e2@nixpkgs.nixlore.dev>
In-Reply-To: <216239@nixpkgs.nixlore.dev>
References: <216239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216239/commits/11b98f7671e27b4a09ca4915ca61fb39d0c2e104
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/uwufetch/default.nix     |  4 ++--
 pkgs/tools/misc/uwufetch/fix-paths.patch | 27 ++++++++++++------------
 2 files changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/misc/uwufetch/default.nix b/pkgs/tools/misc/uwufetch/default.nix
index 03105b13e4ce..ecf85d600e31 100644
--- a/pkgs/tools/misc/uwufetch/default.nix
+++ b/pkgs/tools/misc/uwufetch/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "uwufetch";
-  version = "2.0";
+  version = "2.1";
 
   src = fetchFromGitHub {
     owner = "TheDarkBug";
     repo = pname;
     rev = version;
-    hash = "sha256-2kktKdQ1xjQRIQR2auwveHgNWGaX1jdJsdlgWrH6l2g=";
+    hash = "sha256-cA8sajh+puswyKikr0Jp9ei+EpVkH+vhEp+pTerkUqA=";
   };
 
   patches = [
diff --git a/pkgs/tools/misc/uwufetch/fix-paths.patch b/pkgs/tools/misc/uwufetch/fix-paths.patch
index 4869104819d6..aab140a05840 100644
--- a/pkgs/tools/misc/uwufetch/fix-paths.patch
+++ b/pkgs/tools/misc/uwufetch/fix-paths.patch
@@ -1,20 +1,19 @@
 diff --git a/uwufetch.c b/uwufetch.c
-index f2d7857..8191888 100644
+index cb10909..ddbec3a 100644
 --- a/uwufetch.c
 +++ b/uwufetch.c
-@@ -160,9 +160,9 @@ void print_image(struct info* user_info) {
- 		if (strcmp(user_info->os_name, "android") == 0)
- 			sprintf(command, "viu -t -w 18 -h 8 /data/data/com.termux/files/usr/lib/uwufetch/%s.png 2> /dev/null", user_info->os_name); // image command for android
- 		else if (strcmp(user_info->os_name, "macos") == 0)
--			sprintf(command, "viu -t -w 18 -h 8 /usr/local/lib/uwufetch/%s.png 2> /dev/null", user_info->os_name);
-+			sprintf(command, "viu -t -w 18 -h 8 @out@/lib/uwufetch/%s.png 2> /dev/null", user_info->os_name);
- 		else
--			sprintf(command, "viu -t -w 18 -h 8 /usr/lib/uwufetch/%s.png 2> /dev/null", user_info->os_name); // image command for other systems
-+			sprintf(command, "viu -t -w 18 -h 8 @out@/lib/uwufetch/%s.png 2> /dev/null", user_info->os_name); // image command for other systems
+@@ -179,8 +179,8 @@ int print_image(struct info* user_info) {
+ 	char command[256];
+ 	if (strlen(user_info->image_name) < 1) {
+ 		char* repl_str = strcmp(user_info->os_name, "android") == 0 ? "/data/data/com.termux/files/usr/lib/uwufetch/%s.png"
+-										 : strcmp(user_info->os_name, "macos") == 0 ? "/usr/local/lib/uwufetch/%s.png"
+-																																: "/usr/lib/uwufetch/%s.png";
++										 : strcmp(user_info->os_name, "macos") == 0 ? "@out@/lib/uwufetch/%s.png"
++																																: "@out@/lib/uwufetch/%s.png";
+ 		sprintf(user_info->image_name, repl_str, user_info->os_name); // image command for android
+ 		LOG_V(user_info->image_name);
  	}
- 	printf("\n");
- 	if (system(command) != 0) // if viu is not installed or the image is missing
-@@ -587,9 +587,9 @@ void print_ascii(struct info* user_info) {
+@@ -572,9 +572,9 @@ int print_ascii(struct info* user_info) {
  		if (strcmp(user_info->os_name, "android") == 0)
  			sprintf(ascii_file, "/data/data/com.termux/files/usr/lib/uwufetch/ascii/%s.txt", user_info->os_name);
  		else if (strcmp(user_info->os_name, "macos") == 0)
@@ -23,6 +22,6 @@ index f2d7857..8191888 100644
  		else
 -			sprintf(ascii_file, "/usr/lib/uwufetch/ascii/%s.txt", user_info->os_name);
 +			sprintf(ascii_file, "@out@/lib/uwufetch/ascii/%s.txt", user_info->os_name);
+ 		LOG_V(ascii_file);
  
  		file = fopen(ascii_file, "r");
- 		if (!file) {
