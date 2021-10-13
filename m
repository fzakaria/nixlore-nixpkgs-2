From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nzyme: add builder
Date: Wed, 13 Oct 2021 10:01:40 +0000
Message-ID: <141480.patch.b28dd9396015@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/b28dd93960151cf4435b9284c4ebba5db6f935f2
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/nzyme/builder.sh | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/servers/web-apps/nzyme/builder.sh

diff --git a/pkgs/servers/web-apps/nzyme/builder.sh b/pkgs/servers/web-apps/nzyme/builder.sh
new file mode 100644
index 000000000000..6445a45951dc
--- /dev/null
+++ b/pkgs/servers/web-apps/nzyme/builder.sh
@@ -0,0 +1,13 @@
+source $stdenv/setup
+
+jar=$src
+
+mkdir -p $out/share/java
+cp $jar $out/share/java/nzyme.jar
+
+mkdir -p $out/bin
+cat > $out/bin/nzyme <<EOF
+#! $SHELL -e
+exec $jre/bin/java -jar $out/share/java/nzyme.jar --config-file \$1
+EOF
+chmod +x $out/bin/nzyme
