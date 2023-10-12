From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Thu, 12 Oct 2023 21:15:57 +0000
Message-ID: <252310.r1675219110@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#pullrequestreview-1675219110
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without #206490 (or #259070) this PR will do nothing to many derivations, as `enabledHardeningOptions` is not used unless `hardeningDisable != [] || hardeningEnable != [] || stdenv.hostPlatform.isMusl`, and it falls back to defaults in various build-support scripts.
