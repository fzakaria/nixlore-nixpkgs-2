From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Firefox_shows_public_certificate_authorities_as_=E2=80=9Cnot_re?= =?utf-8?q?cognized_by_Mozilla=E2=80=9D?=
Date: Mon, 07 Jun 2021 12:54:35 +0000
Message-ID: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox (from `pkgs.firefox`) shows “Connection verified by a certificate issuer that is not recognized by Mozilla” even for well-known public certificate authorities (DigiCert, Let's Encrypt, …).

**To Reproduce**
Steps to reproduce the behavior:
1. Install Firefox on NixOS 21.05 from the unmodified `pkgs.firefox` package.
2. Start Firefox with an empty profile; it helpfully opens the “Firefox Privacy Notice” page from https://www.mozilla.org/en-US/privacy/firefox/ (you can also open https://addons.mozilla.org, https://www.nixos.org/, …)
3. Click the padlock icon to the left of the URL bar to open the site information popup.
4. Observe the warning: “Connection verified by a certificate issuer that is not recognized by Mozilla”.

**Expected behavior**
Firefox should not show warnings about not recognized certificate issuers when the site certificate was issued by a well-known public certificate authority (not by some local CA added via policy).

**Screenshots**
![Firefox 89.0](https://user-images.githubusercontent.com/616082/121011476-541f5880-c79f-11eb-90c8-7ab117a7c0ed.png)

**Additional context**
Tested Firefox 89.0 at the most recent `nixos-21.05` commit at the moment (5de44c15758465f8ddf84d541ba300b48e56eda4), 88.0.1 @ d6229c7f5fd2800550697f6ff3d46361e056bb38, 87.0 @ 29058f9a43064ab0fbd2222420ddc1f3339e2a69 — they are all affected; not sure whether it is possible to test some older versions without the need to build them from source. Firefox 78.11.0esr (`pkgs.firefox-esr`) does not have the problem, but I'm not sure whether that older version is actually able to show that warning.

Apparently this is caused by the `nss` change to use p11-kit (#96763). Just for testing I tried to build `nss` without that option:
```sh
nix profile install --impure --expr '(import <nixpkgs> {}).nss.override { useP11kit = false; }'
```
When I inject that library version into Firefox using `LD_PRELOAD=$HOME/.nix-profile/lib/libnss3.so`, the warning about “certificate issuer that is not recognized by Mozilla” disappears.

Note that the problems in Firefox are apparently not limited to that warning — extension installation using `extraPolicies.ExtensionSettings` with `install_url` pointing to `https://addons.mozilla.org/` also does not work, showing messages complaining about unrecognized certificates. The addon manager, however, still works even in this configuration.

**Notify maintainers**
@rnhmjoj
@ajs124
@mweinelt
@lovesegfault

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.37, NixOS, 21.05.20210604.aa57635 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/store/zjmnwn76xzxw3j7v1p98fd0aywpvyylf-source`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126065
