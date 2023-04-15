From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: 1.7.4 -> 1.7.5
Date: Sat, 15 Apr 2023 07:35:30 +0000
Message-ID: <224150.c1509613830@nixpkgs.nixlore.dev>
In-Reply-To: <224150@nixpkgs.nixlore.dev>
References: <224150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224150#issuecomment-1509613830
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Odd, cause I think it helped me at least on master: https://github.com/SomeoneSerge/nixpkgs/commit/bf6728386e93eed758631cec64b4a628034b5b3d

```
❯ nix-build -E "with (import ./. {config.allowUnfree = true;}); let xgb = xgboost.override{rLibrary = true; cudaSupport = true; cudaPackages = cudaPackages_11_7; doCheck = false;}; in rWrapper.override{ packages = [ xgb ]; }"
/nix/store/iz07pw24ndhlyvsg48laq0yp6w5g1dag-R-4.2.3-wrapper
```
