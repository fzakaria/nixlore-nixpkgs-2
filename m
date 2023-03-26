From: "David Bustos" <david@bustos.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/libinput: improve scrollMethod description
Date: Sun, 26 Mar 2023 23:57:40 +0000
Message-ID: <223319.patch.ca4273e64d6e@nixpkgs.nixlore.dev>
In-Reply-To: <223319@nixpkgs.nixlore.dev>
References: <223319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223319/commits/ca4273e64d6ec2c0510e470434759e1280d48b91
X-GitHub-Login: dgbustos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The scrollMethod option can be overridden by the desktop environment.
State this in the description.
Also remove the option values and include a link to the libinput
documentation.
---
 nixos/modules/services/x11/hardware/libinput.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index f77036360e02..4639f8c59deb 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -120,8 +120,9 @@ let cfg = config.services.xserver.libinput;
         example = "edge";
         description =
           lib.mdDoc ''
-            Specify the scrolling method: `twofinger`, `edge`,
-            `button`, or `none`
+            Specify the scrolling method.
+            See <https://wayland.freedesktop.org/libinput/doc/latest/scrolling.html>.
+            Beware this can be overridden by the desktop environment.
           '';
       };
 
