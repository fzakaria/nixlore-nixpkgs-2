From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/dovecot: Improve mailboxes type
Date: Tue, 18 Aug 2020 00:07:20 +0000
Message-ID: <95722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95722
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The previous use of `types.either` disallowed assigning a list at one point and an attrset an another. This fixes this plus some other improvements like:
- Only throwing the deprecation warning once and mentioning the release notes for more info
- Have `config.services.dovecot2.mailboxes` be an attrset instead of a list, by not using `apply`

I couldn't easily keep the informative `name` assignment error, so I removed that in favor of `name` being `readOnly` (meaning it can only be assigned once, which is already done in the module itself).

Ping @Ma27 and @nlewo from the PR that introduced mailboxes as attrsets (nice!) https://github.com/NixOS/nixpkgs/pull/89486

###### Things done

Tested with https://gitlab.com/simple-nixos-mailserver/nixos-mailserver (which uses a list to assign mailboxes) and some custom mailboxes in my own config (which uses an attrset).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95722
base-commit: 6622ba5b25ce4942f54751274576cd7b22515d1c
