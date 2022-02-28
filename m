From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/redis: always bind on localhost by default
Date: Mon, 28 Feb 2022 12:43:10 +0000
Message-ID: <162214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162214
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Restore the behaviour before https://github.com/NixOS/nixpkgs/pull/142635 for named servers, essentially redoing https://github.com/NixOS/nixpkgs/pull/100195.

I believe the default value of `bind` was changed because #142635 made the condition for listening on TCP `bind != null`. But after https://github.com/NixOS/nixpkgs/pull/156004, the condition becomes `port != 0` again, so `bind` should default to the sane localhost value.

See https://gitlab.com/simple-nixos-mailserver/nixos-mailserver/-/merge_requests/268 for even more context

---
GitHub: https://github.com/NixOS/nixpkgs/pull/162214
base-commit: 21968db378c9144f418c1e8e7002316aa8b75776
