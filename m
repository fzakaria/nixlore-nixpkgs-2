From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/modules/flake/source-info: add a section to the nixos manual
Date: Fri, 01 Jul 2022 04:51:15 +0000
Message-ID: <179772.patch.60cfde6f2a44@nixpkgs.nixlore.dev>
In-Reply-To: <179772@nixpkgs.nixlore.dev>
References: <179772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179772/commits/60cfde6f2a4467bf57bf8bb29b7616b310baa0af
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flake-source-info.section.md              | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 nixos/doc/manual/configuration/flake-source-info.section.md

diff --git a/nixos/doc/manual/configuration/flake-source-info.section.md b/nixos/doc/manual/configuration/flake-source-info.section.md
new file mode 100644
index 000000000000..801a3068ae62
--- /dev/null
+++ b/nixos/doc/manual/configuration/flake-source-info.section.md
@@ -0,0 +1,38 @@
+# Flake Configuration Source Information {#sec-flake-source-info}
+
+Perhaps the most significant advantage of a flake-based configuration
+over a legacy configuration is the ability to record the revision of
+the repository from which a NixOS system is built, as shown in the
+following example:
+
+```
+$ nixos-version --json
+{"configurationRevision":"f25d2e456a5a7b2798620e41e183739fdaf057ed"
+,"nixosVersion":"22.11.20220715.a2ec1c5"
+,"nixpkgsRevision":"a2ec1c5fca5f131a26411dd0c18a59fcda3bc974"}
+```
+
+To enable this feature, set
+[](#opt-system.nixos.configuration.sourceInfo) to the source
+information of the flake:
+
+```nix
+{
+  inputs.nixpkgs.url = ...;
+  outputs = { self, nixpkgs }: {
+    nixosConfigurations = {
+      host = nixpkgs.lib.nixosSystem {
+        modules = [
+          { system.nixos.configuration.sourceInfo = self.sourceInfo; }
+        ] ++ ...;
+      };
+    };
+  };
+}
+```
+
+Note that this feature is not enabled by default.  That is because in
+such a case that the repository changes but a specific system's
+configuration, `host` in the above snippet for example, does not
+change, there could be extra unnecessary generations.  Keep this in
+mind while using it.
