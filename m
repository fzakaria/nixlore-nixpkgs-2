From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: late-bind xdg-utils if broken
Date: Fri, 07 Apr 2023 07:25:34 +0000
Message-ID: <225115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225115
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xdg-utils does not cross-compile.  Let's late-bind (using the runtime $PATH) in this scenario so a native-built xdg-utils can be used instead.

See also:
- https://github.com/NixOS/nixpkgs/pull/225112

With this PR and #225112 I am able to `nix build pkgsCross.aarch64-multiplatform.firefox`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225115
base-commit: 671d22f41fdf1f246e35f3e705c581cc87a34b71
