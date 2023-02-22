From: "Aaron Bieber" <aaron@bolddaemon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] + install-setup-hook for openbsd
Date: Wed, 22 Feb 2023 15:58:43 +0000
Message-ID: <217707.patch.710d6dfa873a@nixpkgs.nixlore.dev>
In-Reply-To: <217707@nixpkgs.nixlore.dev>
References: <217707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217707/commits/710d6dfa873a2e4154e9f4057a03f351f4529b9d
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/install-setup-hook.sh | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/install-setup-hook.sh

diff --git a/pkgs/os-specific/bsd/openbsd/install-setup-hook.sh b/pkgs/os-specific/bsd/openbsd/install-setup-hook.sh
new file mode 100644
index 000000000000..4bfd4d785fac
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/install-setup-hook.sh
@@ -0,0 +1,8 @@
+addNetBSDInstallMakeFlags() {
+  export INSTALL_FILE="install -U -c"
+  export INSTALL_DIR="install -U -d"
+  export INSTALL_LINK="install -U -l h"
+  export INSTALL_SYMLINK="install -U -l s"
+}
+
+preConfigureHooks+=(addNetBSDInstallMakeFlags)
