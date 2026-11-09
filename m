From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate `torch.gpuTargetString` instead of removing outright
Date: Mon, 09 Nov 2026 22:31:56 +0000
Message-ID: <221399.c6753240556@nixpkgs.nixlore.dev>
In-Reply-To: <221399@nixpkgs.nixlore.dev>
References: <221399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221399#issuecomment-6753240556
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like remaining useses are linked to ROCM support

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+gpuTargetString&type=code

```bash
$ nix-instantiate --eval -A python3Packages.torch.gpuTargetString --arg config '{ allowUnfree = true; cudaSupport = true; }'
"7.5;8.0;8.6;8.9;9.0;10.0;10.3;12.0;12.1"

$ nix-instantiate --eval --strict -A python3Packages.torch.cudaCapabilities --arg config '{ allowUnfree = true; cudaSupport = true; }'
[ "7.5" "8.0" "8.6" "8.9" "9.0" "10.0" "10.3" "12.0" "12.1" ]

$ nix-instantiate --eval -A python3Packages.torch.gpuTargetString --arg config '{ rocmSupport = true; }'
"gfx900;gfx906;gfx908;gfx90a;gfx942;gfx950;gfx1030;gfx1100;gfx1101;gfx1102;gfx1103;gfx1150;gfx1151;gfx1200;gfx1201"
```

I don't have an AMD gpu so I can't speak to if there is a way to avoid using this
