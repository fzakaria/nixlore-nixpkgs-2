From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.9 -> 5.10
Date: Tue, 05 Sep 2023 10:02:57 +0000
Message-ID: <253280.c1706319695@nixpkgs.nixlore.dev>
In-Reply-To: <253280@nixpkgs.nixlore.dev>
References: <253280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253280#issuecomment-1706319695
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Can you additionally add the following patch, or shall I submit a separate PR?
Without it, the browser plugin does not work if python is not available in your global environment.

~~~nix
diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
index d218d7351b27..2baa77515d8d 100644
--- a/pkgs/applications/office/jabref/default.nix
+++ b/pkgs/applications/office/jabref/default.nix
@@ -10,6 +10,7 @@
 , jdk
 , gradle
 , perl
+, python3
 }:
 
 let
@@ -129,6 +130,7 @@ stdenv.mkDerivation rec {
 
     # script to support browser extensions
     install -Dm755 buildres/linux/jabrefHost.py $out/lib/jabrefHost.py
+    sed -i -e "1s|^.*$|#!${python3}/bin/python|" $out/lib/jabrefHost.py
     install -Dm644 buildres/linux/native-messaging-host/firefox/org.jabref.jabref.json $out/lib/mozilla/native-messaging-hosts/org.jabref.jabref.json
     sed -i -e "s|/opt/jabref|$out|" $out/lib/mozilla/native-messaging-hosts/org.jabref.jabref.json
 
~~~
