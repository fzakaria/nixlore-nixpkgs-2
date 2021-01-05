From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add an authentication plugin to cyrus sasl for XOAUTH2
Date: Tue, 05 Jan 2021 14:11:30 +0000
Message-ID: <108480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108480
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Add XOAUTH2 plugin to cyrus sasl suite of auth mechanisms**
_adding a plugin to cyrus_sasl_

Let's add for example this plugin https://github.com/moriyoshi/cyrus-sasl-xoauth2 to the list of authentication mechanisms. One example use case is to allow mbsync (isync) to authenticate against outlook office365's IMAP server, or Google's.

As https://www.cyrusimap.org/sasl/sasl/developer/plugprog.html mentions:

> All plugins should live in the same directory (generally /usr/lib/sasl2), which the glue code (that is, the interface layer that sits between the plugins and the application) scans when one of the init functions (sasl_server_init or sasl_client_init) is called.

So there's a trick to make the plugin auto-discovered, I can see some options:

- “augment” the cyrus_sasl package with extra entries in the dev output (sort of clunky)
- create a stable entry under `/run/current-system/sw/lib` to group all plugin libs

**Metadata**

* homepage URL: https://github.com/moriyoshi/cyrus-sasl-xoauth2
* source URL: https://github.com/moriyoshi/cyrus-sasl-xoauth2
* license: MIT
* platforms: linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108480
