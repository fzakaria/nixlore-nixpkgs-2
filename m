From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfi: fix download URL
Date: Sun, 25 Apr 2021 19:27:16 +0000
Message-ID: <120614.c826376819@nixpkgs.nixlore.dev>
In-Reply-To: <120614@nixpkgs.nixlore.dev>
References: <120614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120614#issuecomment-826376819
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see, Sage's cypari2 was pinned to 2.1.1 to aid with the staging-next landing, but we migrated to 2.1.2 on master in the meantime and those changes conflicted with each other. Reverting commit c12ef05bda5bf3d31918ee97d717cd3221926e8c should fix those `bnf_get_fu` errors.

@eduardosm If you do have a beefy machine, then a good way to ensure Sage is working is to revert c12ef05b and see if you only get 4 files with failing tests in Hydra (or testing on top of #116365). But if I had to bet, I would bet on the `mpfi` upgrade being safe, so if you don't have the resources to test Sage feel free to proceed with this PR.
