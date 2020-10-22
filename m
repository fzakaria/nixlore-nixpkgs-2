From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: 20.03 -> 20.09 regression with opensmtpd
Date: Thu, 22 Oct 2020 15:30:02 +0000
Message-ID: <101389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101389
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When upgrading from 20.03 to 20.09, opensmtpd stopped working (apparently) due to ownership changes in #91121:

```
Oct 22 14:40:01 hostname systemd[1]: Started opensmtpd.service.
Oct 22 14:40:03 hostname smtpd[758]: warn:  /var/lib/acme/mx.example.com/fullchain.pem: not owned by uid 0
Oct 22 14:40:03 hostname smtpd[758]: smtpd: load_pki_tree: failed to load certificate file
Oct 22 14:40:03 hostname systemd[1]: opensmtpd.service: Main process exited, code=exited, status=1/FAILURE
Oct 22 14:40:03 hostname systemd[1]: opensmtpd.service: Failed with result 'exit-code'.
```

As you can see, opensmtpd seems to require the certificates to be owned by root.
I tried adding `chown root fullchain.pem key.pem` to `security.acme.certs.postRun` but it seems that the ownership resets to `acme` when rebooting.

**To Reproduce**
1. Configure acme to generate a certificate
2. Configure opensmtpd to use the certificate

**Expected behavior**
opensmtpd should start without errors.

**Notify maintainers**
@m1cr0man @lheckemann @mweinelt @flokli 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.72, NixOS, 20.09.git.4d3d4221cad (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101389
