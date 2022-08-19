From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.36.0 -> 0.37.0
Date: Fri, 19 Aug 2022 11:40:45 +0000
Message-ID: <173870.c1220574980@nixpkgs.nixlore.dev>
In-Reply-To: <173870@nixpkgs.nixlore.dev>
References: <173870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173870#issuecomment-1220574980
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably an issue with the runtime trying to use certain CPU capabilities, errors in the log https://hydra.nixos.org/build/186536905/nixlog/1: `Unsupported feature: SIMD support requires SSE3, SSSE3, SSE4.1, and SSE4.2 on x86_64.'` in several places.

I will check later today and disable tests for x86_64-darwin with a comment on why tests are disabled. It's not an optimal solution because we lose that feedback on that platform, but the failure is very tied to the execution environment on x86_64-darwin on the hydra infrastructure.
