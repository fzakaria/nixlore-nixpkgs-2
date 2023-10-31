From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Tue, 31 Oct 2023 17:35:18 +0000
Message-ID: <197885.c1787676481@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1787676481
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice!
I think we shouldn’t add anything to `<package>.tests` that is not also runnable as a (pure) nix test because these get parsed by scripts and bots.
Why not set the `testScript = "${rocmPackages_5.rocm-smi-variants.shared}/bin/rocm-smi"`?
That would be easier to build most tests :)

I think the `rocminfo` test can check the output that it actually detected something (like `rocminfo | grep -E 'Device Type: +GPU'` and `rocm_agent_enumerator | grep -E 'gfx[^0]'`). That makes sure we don’t ship something that’s unable to find GPUs.
