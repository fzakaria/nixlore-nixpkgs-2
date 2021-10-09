From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl-modules: set PERL_HASH_SEED=0
Date: Sat, 09 Oct 2021 08:57:06 +0000
Message-ID: <141083.patch.27b48ac7e34f@nixpkgs.nixlore.dev>
In-Reply-To: <141083@nixpkgs.nixlore.dev>
References: <141083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141083/commits/27b48ac7e34fb7e97ef08458141ec6f820adc9b3
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed non-determinism in perl534Packages.libnet:

  -perl5.34.0-libnet-3.12/lib/perl5/site_perl/5.34.0/Net/libnet.cfg
  +perl5.34.0-libnet-3.12.check/lib/perl5/site_perl/5.34.0/Net/libnet.cfg
   Ordering differences only
   {
  -   'ph_hosts' => [],
      'daytime_hosts' => [],
  +   'ph_hosts' => [],
  ...

It's caused by a raw dump of perl's dictionaries governed
by PERL_HASH_SEED=0. Let's stabilize it's output with and
while at it stabilize execution during build as well.
---
 pkgs/development/perl-modules/generic/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 9beacd65a646..d5da720a5dfc 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -17,6 +17,10 @@ toPerlModule(stdenv.mkDerivation (
 
     checkTarget = "test";
 
+    # Avoid non-deterministic output of associative arrays
+    # (example is libnet package).
+    PERL_HASH_SEED = "0";
+
     # Prevent CPAN downloads.
     PERL_AUTOINSTALL = "--skipdeps";
 
