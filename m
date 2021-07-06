From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Tue, 06 Jul 2021 21:23:39 +0000
Message-ID: <128141.c875091441@nixpkgs.nixlore.dev>
In-Reply-To: <128141@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#issuecomment-875091441
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also add 
```diff
diff --git a/pkgs/servers/tt-rss/default.nix b/pkgs/servers/tt-rss/default.nix
index bd82f8d2890..61ec3eca824 100644
--- a/pkgs/servers/tt-rss/default.nix
+++ b/pkgs/servers/tt-rss/default.nix
@@ -2,7 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "tt-rss";
-  version = "2021-06-21";
+  /* date of the commit ${rev} */
+  year = "21";
+  month = "06";
+  day = "21";
+  version = "20${year}-${month}-${day}";
   rev = "cd26dbe64c9b14418f0b2d826a38a35c6bf8a270";
 
   src = fetchurl {
@@ -13,6 +17,8 @@ stdenv.mkDerivation rec {
   installPhase = ''
     mkdir $out
     cp -ra * $out/
+    # see the code of Config::get_version(). you can check that the version in the footer of the preferences pages is not UNKNOWN
+    echo "${year}.${month}" > $out/version_static.txt
   '';
 
   meta = with lib; {

```
otherwise tt-rss reports the wrong version to plugins, which then may fail.

It's not directly related to your PR, if you don't want to include that I'll make a PR later.
