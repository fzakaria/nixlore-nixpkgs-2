From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-23.05] chromium,ungoogled-chromium,chromedriver: 116.0.5845.187/96 -> 117.0.5938.88"
Date: Wed, 20 Sep 2023 11:15:17 +0000
Message-ID: <256291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256291
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#255696

This is due to some obscure linking issue in the past linking step.
I'll try to look into this, and hopefully revert the revert soon-ish.

The chromium bump is not too severe, in the context of chromium releases
at least, as they are "only" medium severity CVEs 🫠

This has not been caught by ofborg, because it never reached the final
linking step in the buildPhase, due to the globally hardcoded 3600s
timeout.

Failed hydra builds: https://hydra.nixos.org/build/235844127

This reverts merge commit d6274e5a50df8f3c1c8a617cf98ac0d1ae7a00a8.
Which in turn reverts a9e1b120f2e2c4fd9f4a85b99ffe8f64871d108f, 020a58950c8bf52782f6fc57d825884e77466cf5, f5d7664e4c751da3982d702eb1f49414bc565912 and 95ee3b768c16bd2e9f5c95af0232b45c08f71d6f.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256291
base-commit: d7611d0322984df20bc6d955f2f7131344a385b8
