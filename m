From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The interface of the Dokuwiki module has been updated without providing any migration hints
Date: Wed, 29 Sep 2021 07:56:23 +0000
Message-ID: <139853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139853
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/132551 heavily changes the interface of the Dokuwiki NixOS module without providing any hints about which actions should be taken to properly migrate.

All you get after bumping your nixpkgs pin is
```
error: The option `services.dokuwiki.REDACTED.enable' does not exist. Definition values:
       - In `<unknown-file>': true
(use '--show-trace' to show detailed location information)
```
This is not a helpful error message.

We should provide some indication about how to migrate from the 21.05-compliant conf to this new webserever-independent interface through a eval-time warning message. Worst case scenario, we should at least point to the release notes. See https://nixos.org/manual/nixos/stable/index.html#sec-assertions for more information about how to emit such a warning. We should list all the deleted/moved options and trigger a helpful warning for each of them.

We should address this before the ~21.09~ 21.11 branchoff.

Edit: I indeed meant 21.11 branchoff here.

cc @happysalada @onny @1000101.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139853
