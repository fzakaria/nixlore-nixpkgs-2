From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tests/pinnwand: show systemd-analyze security
Date: Thu, 29 Apr 2021 21:55:38 +0000
Message-ID: <121209.patch.f1c32c28096f@nixpkgs.nixlore.dev>
In-Reply-To: <121209@nixpkgs.nixlore.dev>
References: <121209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121209/commits/f1c32c28096f565c0d977bce6cc3a0adb113d267
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Easy way to revisit the hardening setup of the systemd unit.
---
 nixos/tests/pinnwand.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/pinnwand.nix b/nixos/tests/pinnwand.nix
index 0c583e1104de..7f6075c3c742 100644
--- a/nixos/tests/pinnwand.nix
+++ b/nixos/tests/pinnwand.nix
@@ -82,5 +82,7 @@ in
     # remove paste and check that it's not available any more
     client.succeed(f"curl {removal_link}")
     client.fail(f"curl --fail {raw_url}")
+
+    server.log(server.succeed("systemd-analyze security pinnwand"))
   '';
 })
