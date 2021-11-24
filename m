From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos-rebuild: log output to systemd journal
Date: Wed, 24 Nov 2021 16:48:35 +0000
Message-ID: <147272.patch.d0761b24eb28@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272/commits/d0761b24eb286f36e9b249c46e4627962c9015e4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can be viewed with journalctl -t nixos-rebuild
---
 nixos/doc/manual/man-nixos-rebuild.xml                | 2 ++
 pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh | 7 +++++++
 2 files changed, 9 insertions(+)

diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
index 0e0ea5d74b0b..f914fb38c616 100644
--- a/nixos/doc/manual/man-nixos-rebuild.xml
+++ b/nixos/doc/manual/man-nixos-rebuild.xml
@@ -180,6 +180,8 @@
    stop and (re)starts any system services if needed. Please note that
    user services need to be started manually as they aren't detected
    by the activation script at the moment.
+
+   output is logged to the systemd journal and can be viewed with <command>journalctl -t nixos-rebuild</command>.
   </para>
 
   <para>
diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index e5e40dca086e..7b851712c733 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -9,6 +9,13 @@ shopt -s inherit_errexit
 
 export PATH=@path@:$PATH
 
+# save all output to systemd journal
+# 'journalctl -t nixos-rebuild' to inspect
+# tee is used so we still get output to the terminal
+# check if systemd-cat exists and if systemctl exits with 0. if it does not
+# then systemd isn't running(chroot) and cannot use systemd-cat.
+command -v systemd-cat &>/dev/null && systemctl &>/dev/null && exec > >(tee >(systemd-cat -t nixos-rebuild)) 2>&1
+
 showSyntax() {
     exec man nixos-rebuild
     exit 1
