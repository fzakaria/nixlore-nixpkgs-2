From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: security.pki.caCertificateBlacklist is broken
Date: Thu, 16 Jul 2020 06:59:39 +0000
Message-ID: <93230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93230
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Putting a valid certificate name in security.pki.caCertificateBlacklist will cause nixos-rebuild to fail.

**To Reproduce**
Steps to reproduce the behavior:
1. Put this line in configuration.nix:
```
security.pki.caCertificateBlacklist = [ "CFCA EV ROOT" ];
```
2. Run `nixos-rebuild switch`. This command will fail.

**Expected behavior**
`nixos-rebuild` finishes sucessfully.

**Additional context**
```
-> sudo nixos-rebuild switch
building Nix...
building the system configuration...
these derivations will be built:
/nix/store/hrwwwbn9ppm6dah1vic0fc98pngw4l17-nss-cacert-3.52.1.drv
/nix/store/ahivv2n43308diyp21pq37bpv21pafxp-ca-certificates.crt.drv
/nix/store/nh2yi23xk7kc92myj5ibyx2impy055c9-etc.drv
/nix/store/xsnpivrj98rglwyr299cygjp5zy78n6c-nixos-system-office-20.09pre234194.8d05772134f.drv
building '/nix/store/hrwwwbn9ppm6dah1vic0fc98pngw4l17-nss-cacert-3.52.1.drv'...
unpacking sources
unpacking source archive /nix/store/4v4mg0k89qzrrb9vjwckl49ylk38ck1d-nss-3.52.1.tar.gz
source root is nss-3.52.1
setting SOURCE_DATE_EPOCH to timestamp 1589909369 of file nss-3.52.1/nss/trademarks.txt
patching sources
configuring
patching file certdata2pem.py
Hunk #1 succeeded at 88 with fuzz 1.
Hunk #2 succeeded at 101 with fuzz 1.
building
Traceback (most recent call last):
File "certdata2pem.py", line 104, in <module>
print("Certificate %s blacklisted, ignoring." % unicode(obj['CKA_LABEL']).encode('utf-8'))
Ignoring certificate "Verisign Class 1 Public Primary Certification Authority - G3".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
Ignoring certificate "Verisign Class 2 Public Primary Certification Authority - G3".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
NameError: name 'unicode' is not defined
Ignoring certificate "AddTrust Low-Value Services Root".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
Ignoring certificate "Certum Root CA".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
Ignoring certificate "Camerfirma Chambers of Commerce Root".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
Ignoring certificate "Camerfirma Global Chambersign Root".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
Ignoring certificate "SwissSign Platinum CA - G2".  SAUTH=CKT_NSS_MUST_VERIFY_TRUST, EPROT=CKT_NSS_TRUSTED_DELEGATOR
builder for '/nix/store/hrwwwbn9ppm6dah1vic0fc98pngw4l17-nss-cacert-3.52.1.drv' failed with exit code 1
cannot build derivation '/nix/store/ahivv2n43308diyp21pq37bpv21pafxp-ca-certificates.crt.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nh2yi23xk7kc92myj5ibyx2impy055c9-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xsnpivrj98rglwyr299cygjp5zy78n6c-nixos-system-office-20.09pre234194.8d05772134f.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xsnpivrj98rglwyr299cygjp5zy78n6c-nixos-system-office-20.09pre234194.8d05772134f.drv' failed
```
This error message is related to `pkgs/data/misc/cacert/fix-unicode-ca-names.patch`:
``` diff
--- a/certdata2pem.py	2017-08-01 23:10:00.000000000 +0300
+++ b/certdata2pem.py	2017-08-01 23:08:21.131297636 +0300
@@ -88,7 +88,7 @@
 \# Read blacklist.
 blacklist = []
 if os.path.exists('blacklist.txt'):
-    for line in open('blacklist.txt', 'r'):
+    for line in io.open('blacklist.txt', 'r', encoding='utf-8'):
         line = line.strip()
         if line.startswith('#') or len(line) == 0:
             continue
@@ -101,7 +101,7 @@
     if obj['CKA_CLASS'] != 'CKO_NSS_TRUST':
         continue
     if obj['CKA_LABEL'] in blacklist:
-        print("Certificate %s blacklisted, ignoring." % obj['CKA_LABEL'])
+        print("Certificate %s blacklisted, ignoring." % unicode(obj['CKA_LABEL']).encode('utf-8'))
     elif obj['CKA_TRUST_SERVER_AUTH'] == 'CKT_NSS_TRUSTED_DELEGATOR':
         trust[obj['CKA_LABEL']] = True
     elif obj['CKA_TRUST_EMAIL_PROTECTION'] == 'CKT_NSS_TRUSTED_DELEGATOR':
```
I guess this error is caused by switching to python 3.

**Notify maintainers**

@fpletz

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.8, NixOS, 20.09pre234194.8d05772134f (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre234194.8d05772134f, nixpkgs-20.09pre234399.0260f04fe25"`
 - channels(meiyu): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- cacert
# a list of nixos modules affected by the problem
module:
- security.pki.caCertificateBlacklist
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/93230
