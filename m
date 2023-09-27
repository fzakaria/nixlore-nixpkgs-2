From: "Robert Irelan" <robert.irelan@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lib: docs: service environment has specifiers
Date: Wed, 27 Sep 2023 03:53:18 +0000
Message-ID: <257554.patch.ce3652ad16b6@nixpkgs.nixlore.dev>
In-Reply-To: <257554@nixpkgs.nixlore.dev>
References: <257554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257554/commits/ce3652ad16b6617428ffa3a8abe68f0eb427c8b0
X-GitHub-Login: telotortium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarify that `systemd.services.<name>.environment` values contain
specifiers (`%` placeholders expanded by systemd). This is already
documented on `systemd.services.<name>.scriptArgs`, but `environment`
expands specifiers as well.
---
 nixos/lib/systemd-unit-options.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 9c69bda471bb..ed5618b9c889 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -288,7 +288,10 @@ in rec {
         default = {};
         type = with types; attrsOf (nullOr (oneOf [ str path package ]));
         example = { PATH = "/foo/bar/bin"; LANG = "nl_NL.UTF-8"; };
-        description = lib.mdDoc "Environment variables passed to the service's processes.";
+        description = lib.mdDoc ''
+          Environment variables passed to the service's processes.
+          Can contain specifiers (`%` placeholders expanded by systemd, see {manpage}`systemd.unit(5)`).
+        '';
       };
 
       path = mkOption {
