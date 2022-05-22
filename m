From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] makeBinaryWrapper: fix codesign on aarch64-darwin
Date: Sun, 22 May 2022 19:51:07 +0000
Message-ID: <174038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174038
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1133759233

Reverts 8b79ef2c on aarch64-darwin, no-op on other platforms.

~I don't know for sure what's going on, but given that the issue involves code signing, and `cc` was originally added to `deps` to fix code signing issues, I think this is likely to fix the issue.~ https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1133997561

(Adding `cc` to the propagated build inputs is still not great, so unless https://github.com/NixOS/nixpkgs/issues/148189 gets fixed we will probably want to refine that to something like `buildEnv { paths = [ cctools ]; pathsToLink = [ "/bin/codesign_allocate" ]; }`, but now is not the time to experiment.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174038
base-commit: 107b6041bc98bd60040bf9305df2e9cdfd71c255
