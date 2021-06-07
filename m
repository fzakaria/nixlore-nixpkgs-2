From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Mon, 07 Jun 2021 14:29:59 +0000
Message-ID: <126065.c855979104@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-855979104
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe it is a problem in our p11-kit packaging.

Looks like it. In nixpkgs p11-kit uses `--with-trust-paths=/etc/ssl/certs/ca-certificates.crt` — this is apparently a plain OpenSSL-compatible certificate bundle which does not contain any certificate attributes. But in Fedora p11-kit is configured [like this](https://src.fedoraproject.org/rpms/p11-kit/blob/rawhide/f/p11-kit.spec#_84) (they build it with meson):
```
# These paths are the source paths that  come from the plan here:
# https://fedoraproject.org/wiki/Features/SharedSystemCertificates:SubTasks
%meson -Dgtk_doc=true -Dman=true -Dtrust_paths=%{_sysconfdir}/pki/ca-trust/source:%{_datadir}/pki/ca-trust-source
```
`/usr/share/pki/ca-trust-source` comes from [the `ca-certificates` package](https://src.fedoraproject.org/rpms/ca-certificates/tree/rawhide), and contains `ca-bundle.trust.p11-kit`, which looks like this:
```
# This is a bundle of X.509 certificates of public Certificate
# Authorities.  It was generated from the Mozilla root CA list.
# These certificates and trust/distrust attributes use the file format accepted
# by the p11-kit-trust module.
#
# Source: nss/lib/ckfw/builtins/certdata.txt
# Source: nss/lib/ckfw/builtins/nssckbi.h
#
# Generated from:
# NSS_BUILTINS_LIBRARY_VERSION "2.48"
#
[p11-kit-object-v1]
label: "ACCVRAIZ1"
class: x-certificate-extension
object-id: 2.5.29.37
value: "0 %06%03U%1d%25%01%01%ff%04%160%14%06%08%2b%06%01%05%05%07%03%04%06%08%2b%06%01%05%05%07%03%01"
modifiable: false
-----BEGIN PUBLIC KEY-----
MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAm6mrv2FKl68vl2aadF/Q
...
-----END PUBLIC KEY-----

[p11-kit-object-v1]
label: "ACCVRAIZ1"
trusted: true
nss-mozilla-ca-policy: true
modifiable: false
nss-server-distrust-after: "%00"
nss-email-distrust-after: "%00"
-----BEGIN CERTIFICATE-----
MIIH0zCCBbugAwIBAgIIXsO3pkN/pOAwDQYJKoZIhvcNAQEFBQAwQjESMBAGA1UE
...
```
Note `nss-mozilla-ca-policy: true` — this format supports such certificate attributes. Fedora also has some scripts in their packages that can extract the certificate information from that format and write it out in various other formats, such as OpenSSL-compatible certificate bundle, Java key store, …
