From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: ensure nix can fetch data from sandbox
Date: Tue, 07 Sep 2021 10:31:37 +0000
Message-ID: <135689.c914190293@nixpkgs.nixlore.dev>
In-Reply-To: <135689@nixpkgs.nixlore.dev>
References: <135689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135689#issuecomment-914190293
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somewhat related pr https://github.com/NixOS/nixpkgs/pull/136022 would be complementary.

You could add this test to `passthru.tests` in `nix`. This also works for `nixUnstable` if you write something like `passthru.tests.nix-fetch = (pkgs.extend (final: prev: { nix = .....; })).nixosTests.nix-fetch`. The `....` part is tricky without https://github.com/NixOS/nixpkgs/pull/119942 (unmerged as of now) so it's ok if you only do `nix`.
