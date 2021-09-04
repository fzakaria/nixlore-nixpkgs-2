From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Sat, 04 Sep 2021 18:07:02 +0000
Message-ID: <135877.c913015626@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-913015626
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @erdnaxe, @risicle, @sternenseemann -- as mentioned above, I and a couple of other wonderful contributors are working on fixing up [sigtool](https://github.com/thefloweringash/sigtool)'s `codesign` implementation to interoperate with qemu's `entitlement.sh` script, presently as proposed in thefloweringash/sigtool#7.

Assuming that this or a similar PR lands and that nixpkgs is then updated to use the new version of `codesign` that results, this packaging of `qemu` will then be easily fixable, probably best by adding `sigtool` as a conditional `nativeBuildInput` on darwin so that qemu's build-scripts will have access to the (fixed) version of `codesign` that it provides.

Once *this* is done, qemu will then be ad-hoc signed without entitlements and will build but will still only provide `tcg` accelerator on aarch64-darwin until 

1. patches similar to the A. Graf `hvf` accelerator patches tested in mstone/qemu-m1@076cae62b6da3b0fffd40f6fc2171554f09df0b1 are merged and 
2. until nixpkgs+sigtool are further improved to deconflict qemu's codesigning-with-entitlements and the Darwin stdenv's automatic-codesigning-without-entitlements logic.
