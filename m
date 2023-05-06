From: "angaz" <angaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jq installCheck failure on aarch64 cross-compile
Date: Sat, 06 May 2023 20:07:51 +0000
Message-ID: <230389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230389
X-GitHub-Login: angaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/2137dec76549db61decde0142c0c37a72f3c2b62/pkgs/development/tools/jq/default.nix#L55 has a `postInstallCheck` which doesn't work when cross compiling because it tries to run the aarch64 binary on the host machine which will obviously not work. I made an override to disable the `doInstallCheck` and it worked just fine.

I don't know what would be the appropriate way to solve this problem properly, so I made the issue to discuss the solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230389
