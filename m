From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.cargoSetupHook: allow all lints
Date: Fri, 14 Apr 2023 00:55:37 +0000
Message-ID: <225938.c1507778368@nixpkgs.nixlore.dev>
In-Reply-To: <225938@nixpkgs.nixlore.dev>
References: <225938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225938#issuecomment-1507778368
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not a fan of this.

> We've had multiple occurrences of packages that don't compile after a rustc bump due to new lints.

Could you paste some links of them?

To me,
1. [deny-by-default lints](https://doc.rust-lang.org/rustc/lints/listing/deny-by-default.html) usually mean unexpected or (accidentally stabilized) undefined behavior, which should be seen as alerts for behavior bugs. If this occurs, we need to investigate the particular issue and probably patch related code.
2. Suppressing them by default loses the chance to catch issues during auto-update build tests.
3. `RUSTFLAGS`'s priority is too high and can break other project specific setup, as mentioned, #221413
4. `#![deny(warnings)]` is already an anti-pattern and should be unusual.
