From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgsMusl.wxGTK32: fix build for musl (dynamic)
Date: Wed, 11 Jan 2023 15:37:11 +0000
Message-ID: <210213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210213
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgsMusl.wxGTK32: fix building musl dynamic
* Fixes: Erlang / Elixir and it's downstream projects for Musl dynamic.
* Note: Won't fix static, because `wxGTK32` depends on `elfutils`, which is broken for static:
    - Errors as:
      - checking for __thread support... no
        configure: error: __thread support required
    - But elfutils upstream on IRC, informed that:
      - "ebl modules being dlopened, is no longer true, they are build into libdw these days. [static] might just work."
    - As it's an unrelated problem a new PR can be opened for fixing `elfutils` & static.

Feel free to review/merge this PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/210213
base-commit: 6c8644fc37b6e141cbfa6c7dc8d98846c4ff0c2e
