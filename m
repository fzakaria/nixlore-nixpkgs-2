From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.qiskit: 0.32.0 -> 0.32.1
Date: Tue, 23 Nov 2021 20:31:47 +0000
Message-ID: <147048.c977146881@nixpkgs.nixlore.dev>
In-Reply-To: <147048@nixpkgs.nixlore.dev>
References: <147048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147048#issuecomment-977146881
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think the build errors @fabaff had are due to long-running tests in ``qiskit-aqua``, per https://hydra.nixos.org/build/158873896/nixlog/1. They are set to timeout at 30s (I did this because I had some tests NEVER timeout, and didn't want to do that to the hydra machine/users). Your system must be slower/more heavily-loaded than mine, so you're hitting the timeout limit. I'll take a closer look at if those tests should be disabled b/c they're consistently slow, or just extend the timeout (separate PR)
