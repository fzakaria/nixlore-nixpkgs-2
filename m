From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] [WIP] nixos/tests/cagebreak: attempt to fix after upgrade
Date: Tue, 20 Apr 2021 16:31:57 +0000
Message-ID: <119963.patch.d68809b81a68@nixpkgs.nixlore.dev>
In-Reply-To: <119963@nixpkgs.nixlore.dev>
References: <119963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119963/commits/d68809b81a680b2dcad3a564467939856b19af44
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/cagebreak.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/cagebreak.nix b/nixos/tests/cagebreak.nix
index 87f43cc3c321..b2d62f3785eb 100644
--- a/nixos/tests/cagebreak.nix
+++ b/nixos/tests/cagebreak.nix
@@ -75,6 +75,10 @@ in
     user = nodes.machine.config.users.users.alice;
     XDG_RUNTIME_DIR = "/run/user/${toString user.uid}";
   in ''
+    # Normal QEMU drivers don't work after wlroots 0.13 it seems, fix ported
+    # from #119615
+    os.environ["QEMU_OPTS"] = "-vga virtio"
+
     start_all()
     machine.wait_for_unit("multi-user.target")
     machine.wait_for_file("${XDG_RUNTIME_DIR}/wayland-0")
