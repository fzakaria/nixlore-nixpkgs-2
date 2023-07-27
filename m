From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS option request: security.pam.u2f.mode and security.pam.u2f.fallback
Date: Thu, 27 Jul 2023 19:51:42 +0000
Message-ID: <245777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245777
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Topic
The `pam_u2f.so` library supports the following options (copied from manpage):

```
       userpresence=int
           If 1, require user presence during authentication. If 0, do not request user presence during
           authentication. If omitted, fallback to the authenticator’s default behaviour.

       userverification=int
           If 1, require user verification during authentication (e.g. biometrics). If 0, do not request
           user verification during authentication. If omitted, fallback to the authenticator’s default
           behaviour. If enabled, an authenticator with support for FIDO2 user verification is required.

       pinverification=int
           If 1, require PIN verification during authentication. If 0, do not request PIN verification
           during authentication. If omitted, fallback to the authenticator’s default behaviour. If enabled,
           an authenticator with support for a FIDO2 PIN is required.
```
I'm not quite sure how exactly the options should look like but they should have the ability to express all 8 possible configurations. The fall back option is for the very common use case where you would like to attempt u2f again but in a different mode. This is particularly useful when e.g. unreliable biometric authentication fails.

## Maintainers

NixOS options don't have maintainers so I chose the maintainer of pam-u2f

@philandstuff

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245777
