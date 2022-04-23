From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rabbitmq-server doesn't build on x86_64-darwin
Date: Sat, 23 Apr 2022 14:52:33 +0000
Message-ID: <169956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169956
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/169684 we noticed that `rabbitmq-server` doesn't build on `x86_64-darwin` anymore despite no changes relevant to this.

This is probably due to a cross-compilation issue in erlang on darwin. @reckenrode did some valuable research on this: https://github.com/NixOS/nixpkgs/pull/169684#issuecomment-1107470733

Probably, `elixir` and `erlang` need to go to `depsBuildBuild`, but this doesn't fix the problem entirely.

CC @armeenm @NixOS/darwin-maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169956
