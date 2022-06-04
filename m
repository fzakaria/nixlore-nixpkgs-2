From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 3.3.2 -> 4.0.0
Date: Sat, 04 Jun 2022 12:38:27 +0000
Message-ID: <175752.c1146601419@nixpkgs.nixlore.dev>
In-Reply-To: <175752@nixpkgs.nixlore.dev>
References: <175752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175752#issuecomment-1146601419
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, I don't know if this was already noticed but this update pulls rustc as a runtime dependency.

We've had this issue in the past and we fixed it here: https://github.com/NixOS/nixpkgs/pull/123414/files#diff-9b5cf33e6d36fc15bc1e54945cdaf1ac9be1e988bdc6cc91af70df5b1f81d075R30-R37 That bit of code caused the build to fail with version 4.0.0, and it seems that `html2md` is no longer a dependency of `texlab`, according to https://github.com/latex-lsp/texlab/blob/v4.0.0/Cargo.lock . Perhaps @kira-bruneau would be able to track the source of the `rustc` reference now? Very impressive how you found it in back then..
