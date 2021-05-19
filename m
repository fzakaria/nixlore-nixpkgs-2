From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.trivial is always a changed path
Date: Wed, 19 May 2021 20:58:44 +0000
Message-ID: <123572.c844468240@nixpkgs.nixlore.dev>
In-Reply-To: <123572@nixpkgs.nixlore.dev>
References: <123572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123572#issuecomment-844468240
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I did, and it's been more than 12 hours since the commit landed.

At the same time my original repro doesn't see the issue:
```
# nix-instantiate https://github.com/NixOS/nixpkgs/archive/8e9d803bac9faaa6fcd619ab2131375b7e2be64d.tar.gz -A tests.trivial
unpacking 'https://github.com/NixOS/nixpkgs/archive/8e9d803bac9faaa6fcd619ab2131375b7e2be64d.tar.gz'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/xy4x1frfxfxzbxw3kf5d4zcpn5pr4f4s-vm-test-run-nixpkgs-trivial-builders.drv
# nix-instantiate https://github.com/NixOS/nixpkgs/archive/68c618cba3855568e9a3194823354e049635666d.tar.gz -A tests.trivial
unpacking 'https://github.com/NixOS/nixpkgs/archive/68c618cba3855568e9a3194823354e049635666d.tar.gz'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/xy4x1frfxfxzbxw3kf5d4zcpn5pr4f4s-vm-test-run-nixpkgs-trivial-builders.drv
```
