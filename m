From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pleroma: fix release cookie generator
Date: Fri, 06 May 2022 16:01:10 +0000
Message-ID: <171831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171831
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

b9cfbcafdf0ca9573de1cdc06137c020e70e44a8 introduced a bug: hexdump was
not present in the path, we hence ended up generating empty release
cookies. This is a security issue.

This issue was fixed part of 71d9048f72e4ec7afffbcd562f14d53714110522
which has since been reverted by
96aaf29234d4dd39d3fcd49452039269f4730f4f.

Re-introducing the cookie generation fix and forcing the rotation of
the empty cookies.

Cc: @yu-re-ka

---
GitHub: https://github.com/NixOS/nixpkgs/pull/171831
base-commit: e37af18b4edafd0ef4fcff72e00c7714dcab2b4d
