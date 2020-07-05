From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/manual: fix build
Date: Sun, 05 Jul 2020 12:36:11 +0000
Message-ID: <92329.patch.5bc22adb5aca@nixpkgs.nixlore.dev>
In-Reply-To: <92329@nixpkgs.nixlore.dev>
References: <92329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92329/commits/5bc22adb5aca3defcb8dbebbc1a18f1b55b42fed
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option names must be `opt-<full-option-name>` in docbook XML.
---
 nixos/modules/services/mail/roundcube.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index f90f27afb828..a0bbab64985b 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -99,8 +99,10 @@ in
       type = types.int;
       default = 18;
       description = ''
-        The maximum attachment size in MB. Note: Since roundcube only uses 70% of max upload values configured in php
-        30% is added to <xref linkend="maxAttachmentSize"/>.
+        The maximum attachment size in MB.
+
+        Note: Since roundcube only uses 70% of max upload values configured in php
+        30% is added automatically to <xref linkend="opt-services.roundcube.maxAttachmentSize"/>.
       '';
       apply = configuredMaxAttachmentSize: "${toString (configuredMaxAttachmentSize * 1.3)}M";
     };
