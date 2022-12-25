From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/public-inbox: fix incorrectly restrictive option type
Date: Sun, 25 Dec 2022 13:48:43 +0000
Message-ID: <207693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207693
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `freeformType` of `settings.publicinbox` in this module prevented users from setting settings on the `publicinbox` section itself (which is necessary for making e.g. IMAP work correctly), and only allowed configuration of nested per-inbox sections.

In general I believe that these overly specific types which are traditional in NixOS, and this kind of config generation, are a huge footgun. This commit is the least invasive change that makes the module work correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207693
base-commit: 4ec86b13c9bf2112ced4111a420c2c800729112f
