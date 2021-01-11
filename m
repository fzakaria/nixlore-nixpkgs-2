From: "zeripath" <zeripath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sqlite needs sqlite_unlock_notify tag to prevent deadlock
Date: Mon, 11 Jan 2021 07:57:32 +0000
Message-ID: <109004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109004
X-GitHub-Login: zeripath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At:

https://github.com/NixOS/nixpkgs/blob/ffce5a082b464f0715ac4028d7bc79171f20203e/pkgs/applications/version-management/gitea/default.nix#L40

This should also add `sqlite_unlock_notify` as per Gitea's docs. (https://docs.gitea.io/en-us/install-from-source/#build )

Without this tag sqlite will frequently report that the database is locked and cause multiple internal server errors.

See https://github.com/go-gitea/gitea/issues/14274#issuecomment-757681995

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109004
