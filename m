From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix: 3.5.4 -> 3.5.6
Date: Sat, 01 Aug 2020 20:03:58 +0000
Message-ID: <94457.c667580428@nixpkgs.nixlore.dev>
In-Reply-To: <94457@nixpkgs.nixlore.dev>
References: <94457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94457#issuecomment-667580428
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>The tests haven't been updated for 632104e5a4629959f04b91d851b8d625d4661b53.</s> Done in #94484.
```sh
❯ nix-build nixos/tests/postfix.nix
error: 
Failed assertions:
- The option definition `services.postfix.sslCACert' in `<unknown-file>' no longer has any effect; please remove it.
services.postfix.sslCACert was replaced by services.postfix.tlsTrustedAuthorities. In case you intend that your server should validate requested client certificates use services.postfix.extraConfig.

(use '--show-trace' to show detailed location information)
```
The fix should be as simple as
```patch
diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
index 0d677427d76..9dbcf689122 100644
--- a/nixos/tests/postfix.nix
+++ b/nixos/tests/postfix.nix
@@ -1,4 +1,4 @@
-let 
+let
   certs = import ./common/acme/server/snakeoil-certs.nix;
 in
 import ./make-test-python.nix {
@@ -10,7 +10,7 @@ import ./make-test-python.nix {
       enable = true;
       enableSubmission = true;
       enableSubmissions = true;
-      sslCACert = certs.ca.cert;
+      tlsTrustedAuthorities = certs.ca.cert;
       sslCert = certs."acme.test".cert;
       sslKey = certs."acme.test".key;
       submissionsOptions = {
```
