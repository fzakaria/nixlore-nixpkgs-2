From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Respect global config.cudaSupport
Date: Fri, 31 Mar 2023 13:19:25 +0000
Message-ID: <224068.c1491915827@nixpkgs.nixlore.dev>
In-Reply-To: <224068@nixpkgs.nixlore.dev>
References: <224068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224068#issuecomment-1491915827
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is particularly dangerous: https://github.com/NixOS/nixpkgs/pull/224068/commits/f8a5692a5af39c6f661fce95b4e2500e28cba4ab. Ideally we'd have tests that check that when we set `config.cudaSupport = true` the respective packages are actually built with cuda.

Potential footgun sources: many packages supply multiple variants using a pattern like `pkgWithCuda = pkgVanilla.override { cudaSupport = true; }`
