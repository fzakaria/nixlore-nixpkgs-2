From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/pulseaudio: add test for pacmd
Date: Fri, 26 Aug 2022 14:03:58 +0000
Message-ID: <188399.patch.d420a7a6e680@nixpkgs.nixlore.dev>
In-Reply-To: <188399@nixpkgs.nixlore.dev>
References: <188399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188399/commits/d420a7a6e68040b91d205ef7b3a13c7a457a9afb
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `pacmd` only connects to user session daemons,
so we have to skip it in system wide mode.

(cherry picked from commit 64d256ab15392c3b4059422e9dfe2eec46a9fece)
---
 nixos/tests/pulseaudio.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index c0376204defe..dc8e33ccd559 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -60,6 +60,11 @@ let
           ''}
           machine.screenshot("testPlay")
 
+          ${lib.optionalString (!systemWide) ''
+            machine.send_chars("pacmd info && touch /tmp/pacmd_success\n")
+            machine.wait_for_file("/tmp/pacmd_success")
+          ''}
+
           # Pavucontrol only loads when Pulseaudio is running. If it isn't, the
           # text "Dummy Output" (sound device name) will never show.
           machine.send_chars("pavucontrol\n")
