From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.safetensors: Use torchWithoutCuda for tests
Date: Thu, 03 Dec 2026 04:25:10 +0000
Message-ID: <249241.c7367621295@nixpkgs.nixlore.dev>
In-Reply-To: <249241@nixpkgs.nixlore.dev>
References: <249241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249241#issuecomment-7367621295
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased onto master (d23cfde05cab, x86_64-linux), `safetensors` still gets a different drvPath with `config.cudaSupport = true`: nix-diff shows the only remaining difference is `torchWithoutCuda`'s `triton` input, which is still built with CUDA because `torch.override { cudaSupport = false; }` doesn't reach it.
