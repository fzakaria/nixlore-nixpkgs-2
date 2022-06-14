From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] setup.sh: verify that `find` is from findutils
Date: Tue, 14 Jun 2022 22:30:38 +0000
Message-ID: <177693.patch.7a713fe2413f@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693/commits/7a713fe2413ff1cdb96f8007dc39dffe638e2060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #168413 causes `setup.sh` to use `find`.  Packages which put
`busybox` into their `nativeBuildInputs` will have `$busybox/bin/find`
ahead of `$findutils/bin/find` in `$PATH` when `setup.sh` is run,
causing `setup.sh` to fail.

Let's check that `find` is really from findutils so we can provide a
more useful error message.

The `setup.sh` script already does a similar check to make sure that
the shell it is running under is `bash` rather than some other shell.

A longer-term solution to the problem of `busybox`'s outpaths
conflicting with `stdenv`s is described here:

  https://github.com/NixOS/nixpkgs/pull/177682#issuecomment-1155730371
---
 pkgs/stdenv/generic/setup.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 40ffd9344e34..9d2d9aecc5b0 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1022,6 +1022,15 @@ configurePhase() {
             fixLibtool "$i"
         done
 
+        # Make sure `find` is the full `find` from findutils, rather
+        # than from busybox or some other implementation.  This is
+        # analogous to `shellcheck shell=bash` at the top of this
+        # file.
+        if (( $(find --version | grep -q 'GNU findutils') != 0 )); then
+            echo 'the find in $PATH is not findutils'
+            exit -1
+        fi
+
         # replace `/usr/bin/file` with `file` in any `configure`
         # scripts with vendored libtool code.  Preserve mtimes to
         # prevent some packages (e.g. libidn2) from spontaneously
