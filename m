From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spark2014: fix incomplete install (#208830)
Date: Tue, 03 Jan 2023 07:04:39 +0000
Message-ID: <208851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208851
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous installPhase was only using `make install`, while the real target needed is `make install-all`. This installs many missing tools under `$out/libexec/`, such as the missing `gnatwhy3` binary, which was the root cause of #208830.

With this, gnatprove can now successfully discharge and prove things with solvers like Z3, etc.

And, because it also includes `why3server`, we don't need to use wrapProgram on it anymore, either!

Closes #208830

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208851
base-commit: 605d013aac535336042ff2a1b0151475978ba1cb
