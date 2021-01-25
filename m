From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] nixos/shellPkgs: added doc
Date: Mon, 25 Jan 2021 12:11:00 +0000
Message-ID: <110762.patch.c1d02ed7e950@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/c1d02ed7e9505fb2c8d8609827c3ea57fa68a10e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/index.xml        |  1 +
 doc/languages-frameworks/shell.section.md | 11 +++++++++++
 2 files changed, 12 insertions(+)
 create mode 100644 doc/languages-frameworks/shell.section.md

diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
index 3d5b2f738976..7ba4dbd8f204 100644
--- a/doc/languages-frameworks/index.xml
+++ b/doc/languages-frameworks/index.xml
@@ -36,6 +36,7 @@
  <xi:include href="r.section.xml" />
  <xi:include href="ruby.section.xml" />
  <xi:include href="rust.section.xml" />
+ <xi:include href="shell.section.xml" />
  <xi:include href="texlive.section.xml" />
  <xi:include href="titanium.section.xml" />
  <xi:include href="vim.section.xml" />
diff --git a/doc/languages-frameworks/shell.section.md b/doc/languages-frameworks/shell.section.md
new file mode 100644
index 000000000000..850c721de6b5
--- /dev/null
+++ b/doc/languages-frameworks/shell.section.md
@@ -0,0 +1,11 @@
+# Shell Packages
+Many packages provide some shell script that gives extra functionality if `source`d from the shell.
+Those need to have extra outputs called `${shell}_${phase}` where:
+* shell refers to the specific shell it needs to be included (either bash, fish or zsh).
+* phase refers to when the file will be sourced, this can be one of:
+* * `interactiveShellInit`,if it needs to be included in the interactive shell initialization
+* * `shellInit` if the code needs to be included in the normal shell initiaalization
+* * `loginShellInit` if the code is meant to be included in the login shell initialization.
+* * `promptInit` if the codeis needed to initialize the shell prompt.
+
+Then, nixos users can add those packages to their shell initialization by adding them to `environment.shellPkgs` option.
