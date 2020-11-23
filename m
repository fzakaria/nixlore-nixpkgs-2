From: "Pamplemousse" <xav.maso@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] security-wordlists: Add documentation
Date: Mon, 23 Nov 2020 22:26:29 +0000
Message-ID: <104712.patch.d91815be5038@nixpkgs.nixlore.dev>
In-Reply-To: <104712@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712/commits/d91815be5038b8a9b75e67791c57a0f244cfba8d
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Pamplemousse <xav.maso@gmail.com>
---
 doc/builders/packages/index.xml               |  1 +
 .../packages/security-wordlists.section.md    | 70 +++++++++++++++++++
 2 files changed, 71 insertions(+)
 create mode 100644 doc/builders/packages/security-wordlists.section.md

diff --git a/doc/builders/packages/index.xml b/doc/builders/packages/index.xml
index a2bcd4315311..c2336c370e30 100644
--- a/doc/builders/packages/index.xml
+++ b/doc/builders/packages/index.xml
@@ -21,6 +21,7 @@
  <xi:include href="opengl.section.xml" />
  <xi:include href="shell-helpers.section.xml" />
  <xi:include href="steam.section.xml" />
+ <xi:include href="security-wordlists.section.xml" />
  <xi:include href="cataclysm-dda.section.xml" />
  <xi:include href="urxvt.section.xml" />
  <xi:include href="weechat.section.xml" />
diff --git a/doc/builders/packages/security-wordlists.section.md b/doc/builders/packages/security-wordlists.section.md
new file mode 100644
index 000000000000..dfa43bc82ff4
--- /dev/null
+++ b/doc/builders/packages/security-wordlists.section.md
@@ -0,0 +1,70 @@
+# Security Wordlists {#security-Wordlists}
+
+The `security-wordlists` package, defined in [pkgs/tools/security/wordlists/](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/wordlists/), allows to install and access popular security lists of words.
+It can be configured to specify which ones to include.
+
+## Usage
+
+### In a shell
+
+Commonly, it can be used with the following:
+
+- Get a shell with the `security-wordlists` package including the `nmap` and `rockyou` wordlists.
+```bash
+nix-shell -p 'security-wordlists.withLists(ps: with ps; [ nmap rockyou ])'
+```
+- Two commands are available in this shell:
+  - `wordlists`, to spell out the available wordlists and their location in the store
+  ```bash
+  [nix-shell:~]$ wordlists
+  /nix/store/<HASH>-wordlists-unstable-2020-11-23/share
+  └── nmap.lst -> /nix/store/<HASH>-nmap.lst-unstable-2020-10-19/share/nmap.lst
+  └── rockyou.txt -> /nix/store/y1521i0h8pfkdkv1c91fdp76g49kwki8-rockyou-0.3-1kali3/share/rockyou.txt
+
+  0 directories, 2 files
+  ```
+  - `wordlists_path`, to print the store location where the included lists are bundled
+  ```bash
+  [nix-shell:~]$ wordlists_path
+  /nix/store/<HASH>-wordlists-unstable-2020-11-23/share
+
+  [nix-shell:~]$ cat "$(wordlists_path)/nmap.lst"
+  [... content of nmap.lst ...]
+  ```
+
+### In an expression
+
+The different security wordlists available can themselves individually be imported inside a nix expression.
+For example:
+
+```nix
+with import <nixpkgs> { };
+
+stdenv.mkDerivation {
+  name = "example";
+
+  buildInputs = with security-wordlists.pkgs; [ nmap rockyou ];
+
+  # [...]
+}
+```
+
+## Help
+
+### List the available wordlists
+
+```nix
+# list_wordlists.nix
+with import <nixpkgs> {};
+
+let
+  scopeAttrs = builtins.attrNames (stdenv.lib.makeScope pkgs.newScope(_: {}));
+in
+  builtins.attrNames (
+    builtins.removeAttrs pkgs.security-wordlists.pkgs scopeAttrs
+  )
+```
+
+```bash
+nix-instantiate --eval list_wordlists.nix
+```
