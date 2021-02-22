From: "kvtb" <76634406+kvtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/15] ammonite: filterSourceDirs.pl in separate file
Date: Mon, 22 Feb 2021 01:08:28 +0000
Message-ID: <113967.patch.6d7be608bc6d@nixpkgs.nixlore.dev>
In-Reply-To: <113967@nixpkgs.nixlore.dev>
References: <113967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113967/commits/6d7be608bc6d8557696aa3a658b2d506dd745fd5
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ammonite/filterSourceDirs.pl        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)
 create mode 100644 pkgs/development/tools/ammonite/filterSourceDirs.pl

diff --git a/pkgs/development/tools/ammonite/filterSourceDirs.pl b/pkgs/development/tools/ammonite/filterSourceDirs.pl
new file mode 100644
index 000000000000..3447c6d23d9b
--- /dev/null
+++ b/pkgs/development/tools/ammonite/filterSourceDirs.pl
@@ -0,0 +1,26 @@
+#!/usr/bin/env perl
+
+# it checks if paths like "./amm/compiler/src/main/scala-not-2.12.13+-2.13.1+/ammonite/compiler/MakeReporter.scala" are suitable for a particular scala version
+
+use strict;
+use List::Util qw(any);
+
+my $scalaVersion = $ARGV[0];
+die unless $scalaVersion =~ /^(\d+)\.(\d+)\.(\d+)(-.+)?$/;
+my ($major, $minor, $patch) = @{^CAPTURE};
+
+sub check {
+  my $code = shift;
+  return !check($1)                                                    if $code =~ /^not-(.+)/;                   # negation
+  return any { check($_) } split(/-/,$code)                            if $code =~ /-/;                           # ANY-sequence
+  return $major eq $1                                                  if $code =~ /^(\d+)$/;                     # exact major version
+  return $major eq $1 && $minor eq $2                                  if $code =~ /^(\d+)\.(\d+)$/;              # exact major.minor version
+  return $major eq $1 && $minor eq $2 && $3 <= $patch                  if $code =~ /^(\d+)\.(\d+)\.(\d+)\+?$/;    # open range
+  return $major eq $1 && $minor eq $2 && $3 <= $patch && $patch <= $4  if $code =~ /^(\d+)\.(\d+)\.(\d+)_(\d+)$/; # closed range
+  die "unknown predicate $code\n";
+}
+
+while (<STDIN>) {
+  next if /\/scala-([^\/]+)\// && !check($1);
+  print
+}
