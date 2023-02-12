From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mutt: assert relations between configuration options
Date: Sun, 12 Feb 2023 17:46:49 +0000
Message-ID: <216031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216031
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Existing postPatch/postInstall phases bring reference to "openssl" if gpgme or
smime are enabled, regardless of "enableSSL" configuration option.

To avoid unnecessary illusion we refuse to evaluate "+gpgme -ssl" configuration
instead of building output that does not match requested configuration.

maintainers: @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216031
base-commit: 0e2ed40a8b6ccfcefad3fc6f5192ed38a9a9d995
