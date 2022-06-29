From: "Will Morrison" <34083697+MorrisonWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supabase-cli: init at 0.28.0
Date: Wed, 29 Jun 2022 21:22:20 +0000
Message-ID: <179624.patch.4bfaa7ef566f@nixpkgs.nixlore.dev>
In-Reply-To: <179624@nixpkgs.nixlore.dev>
References: <179624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179624/commits/4bfaa7ef566fb5402e20b2bad7e13046babb0357
X-GitHub-Login: MorrisonWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/supabase-cli/default.nix            | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/development/tools/supabase-cli/default.nix

diff --git a/pkgs/development/tools/supabase-cli/default.nix b/pkgs/development/tools/supabase-cli/default.nix
new file mode 100644
index 000000000000..0b387917b20a
--- /dev/null
+++ b/pkgs/development/tools/supabase-cli/default.nix
@@ -0,0 +1,35 @@
+{ lib, buildGo118Module, fetchFromGitHub }:
+
+buildGo118Module rec {
+  pname = "supabase-cli";
+  version = "0.28.0";
+
+  src = fetchFromGitHub {
+    owner = "supabase";
+    repo = "cli";
+    rev = "v${version}";
+    sha256 = "kY4QTtmgi/uU2e86oQrLI9In3A0JykMr5Q4Glc96H6Q=";
+  };
+
+  vendorSha256 = "uV0pAK9TDrDplUJ0NkhG0mtAFhgBQmUI8seizDRxohA=";
+  subPackages = [ "." ];
+
+  postInstall = ''
+    mv $out/bin/cli $out/bin/supabase;
+  '';
+
+  meta = with lib; {
+    description = "Supabase CLI";
+    homepage = "https://github.com/supabase/cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ morrisonwill ];
+
+    longDescription = ''
+      The Supabase CLI interacts with Supabase projects. Currently, it can do the following:
+       - Run Supabase locally
+       - Manage database migrations
+       - Create and developing Edge Functions
+       - Push your local changes to production
+    '';
+  };
+}
