From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hardening flags: enable `fortify3` by default
Date: Sat, 29 Jul 2023 10:41:09 +0000
Message-ID: <224822.c1656702009@nixpkgs.nixlore.dev>
In-Reply-To: <224822@nixpkgs.nixlore.dev>
References: <224822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224822#issuecomment-1656702009
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These warnings are quite widespread and annoying. I also note that, because our hardening flags are _prepended_ to the invocation's command line, in cases where the build process also sets `_FORTIFY_SOURCE` _their_ setting wins.

So.. a few options to resolve this:
 - Detect `-D_FORTIFY_SOURCE=` in the invocation's `params` and simply omit adding our own `-D_FORTIFY_SOURCE=` in this case, allowing _their_ setting to win, but suppressing the warnings (this would be the simplest implementation and the `-pie` handling already inspects `params` in `add-hardening.sh` so we wouldn't be the first..).
 - Scrub the invocation's `params` to remove `-D_FORTIFY_SOURCE=` flags, effectively forcing _our_ setting.
 - Split `hardeningCFlags` into _before_ and _after_ arrays, adding our `-U_FORTIFY_SOURCE`/`-D_FORTIFY_SOURCE=` combo to the _after_ array, forcing _our_ setting.

Opinions? I think in principal I'd prefer forcing _our_ setting, but the simplicity of the first option is seductive and is closest to what is already happening.
