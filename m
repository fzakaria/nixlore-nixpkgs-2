From: "Sebastian Walz" <sivizius@sivizius.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/security/ca: Increased description-verbosity Added the info, that additionally the certificates listed in `certificates` and `certificateFiles`, those of the Mozilla Trust Store are used as well. Additionally to the names of certificate listed in `caCertificateBlacklist`, `pkgs.cacert` also blacklists the root certificates by TrustCor.
Date: Thu, 27 Apr 2023 13:48:14 +0000
Message-ID: <228530.patch.0042e04099c2@nixpkgs.nixlore.dev>
In-Reply-To: <228530@nixpkgs.nixlore.dev>
References: <228530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228530/commits/0042e04099c2ce5989159483b72decbe68b1aee5
X-GitHub-Login: sivizius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ca.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index c704e2c1f51c..de72a7f7d4c2 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -24,11 +24,11 @@ in
       default = [];
       example = literalExpression ''[ "''${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt" ]'';
       description = lib.mdDoc ''
-        A list of files containing trusted root certificates in PEM
-        format. These are concatenated to form
-        {file}`/etc/ssl/certs/ca-certificates.crt`, which is
-        used by many programs that use OpenSSL, such as
-        {command}`curl` and {command}`git`.
+        A list of files containing trusted root certificates in PEM format.
+        These are concatenated with the certificates of the Mozilla Trust Store and
+        those listed in {option}`security.pki.certificates`
+        to form  {file}`/etc/ssl/certs/ca-certificates.crt`,
+        which is used by many programs that use OpenSSL, such as {command}`curl` and {command}`git`.
       '';
     };
 
@@ -49,6 +49,9 @@ in
       '';
       description = lib.mdDoc ''
         A list of trusted root certificates in PEM format.
+        These are concatenated with the certificates of the Mozilla Trust Store and
+        those listed in {option}`security.pki.certificateFiles`
+        to form  {file}`/etc/ssl/certs/ca-certificates.crt`,
       '';
     };
 
@@ -61,10 +64,10 @@ in
         "Certification Authority of WoSign G2"
       ];
       description = lib.mdDoc ''
-        A list of blacklisted CA certificate names that won't be imported from
-        the Mozilla Trust Store into
-        {file}`/etc/ssl/certs/ca-certificates.crt`. Use the
-        names from that file.
+        A list of blacklisted CA certificate names that will not be imported from the Mozilla Trust Store into
+        {file}`/etc/ssl/certs/ca-certificates.crt`.
+        Use the names from that file.
+        Additionally to those listed here, the root certificates by TrustCor are always blacklisted.
       '';
     };
 
