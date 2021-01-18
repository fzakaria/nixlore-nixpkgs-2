From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] manual: Element: Fix misleading `base_url`.
Date: Mon, 18 Jan 2021 03:39:05 +0000
Message-ID: <109691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109691
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Judging from `"${pkgs.element-web}/config.sample.json"`, this needs to be an `https://` URL; the same thing you've set for the nginx `virtualHosts` entry.

With the config without `https://` at the front I get from Element when loading it in the browser:

> ### Your Element is misconfigured
> Invalid base_url for m.homeserver

(Note the current approach may have been correct in the past, I didn't check that.)

###### Things done

- [x] Ensured that relevant documentation is up to date

---

CC @Ma27 who added the manual entry in commit 849e16888f439d98ba99c6a67123033edaa56663.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109691
base-commit: e1340190a9691bb236793dfd78a055cc7f0fb147
