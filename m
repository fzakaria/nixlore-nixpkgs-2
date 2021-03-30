From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/amdgpu: remove
Date: Tue, 30 Mar 2021 00:47:56 +0000
Message-ID: <117519.c809821242@nixpkgs.nixlore.dev>
In-Reply-To: <117519@nixpkgs.nixlore.dev>
References: <117519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117519#issuecomment-809821242
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using amdgpu driver on a SI/CIK card requires setting those kernel parameters:
```nix
boot.kernelParams = [ 
  # For SI - Southern Islands (GCN 1) cards.
  "radeon.si_support=0" "amdgpu.si_support=1"
  # For CIK - Sea Islands (GCN 2) cards.
  "radeon.cik_support=0" "amdgpu.cik_support=1"
];
```
So even when radeon is not available - amdgpu won't be used without manually enabling support for such cards, hence why blacklisting radeon module only does harm.

And disabling SI/CIK support for radeon driver should fix issues with it being used, when both drivers are enabled.

Maybe we can add some module that sets those options by demand?
