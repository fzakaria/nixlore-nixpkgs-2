From: "Nick Bathum" <nickbathum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix image-contents test
Date: Mon, 27 Feb 2023 02:28:08 +0000
Message-ID: <218548.patch.d4c1af4e19b6@nixpkgs.nixlore.dev>
In-Reply-To: <218548@nixpkgs.nixlore.dev>
References: <218548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218548/commits/d4c1af4e19b69790a00c100c6d9d933fef923134
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add 'backing_fmt' option to `qemu-img create` call. This is required
when using a backing file since QEMU 6.1.

See https://www.qemu.org/docs/master/about/removed-features.html#qemu-img-backing-file-without-format-removed-in-6-1
---
 nixos/tests/common/ec2.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/common/ec2.nix b/nixos/tests/common/ec2.nix
index 6ed420e0aae7..297889a58401 100644
--- a/nixos/tests/common/ec2.nix
+++ b/nixos/tests/common/ec2.nix
@@ -37,6 +37,8 @@ with pkgs.lib;
                 "-f",
                 "qcow2",
                 "-o",
+                "backing_fmt=qcow2",
+                "-o",
                 "backing_file=${image}",
                 disk_image,
             ]
