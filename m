From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox module: unable to pass third-party native messaging hosts
Date: Thu, 20 Apr 2023 17:34:15 +0000
Message-ID: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'd like to use an out-of-tree (or to-be-PR'ed) native messaging host package. 

The way https://github.com/NixOS/nixpkgs/pull/201033 currently sets this up requires me to edit `nixos/modules/programs/firefox.nix` and add a custom NixOS option to enable that specific application - it's not possible to just configure an additional native messaging host by passing another derivation via `nixpkgs.config.firefox`.

IMHO `nixpkgs.config.firefox.nativeMessagingHosts` should be a list of packages (or paths pointing to the JSON files themselves), allowing to add arbitrary native messaging hosts, and the current options should just add to it.

Pinging @linsui @danth @AndersonTorres, WDYT?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227303
