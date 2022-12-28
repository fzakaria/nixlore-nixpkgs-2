From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin.postFixupSignHook: use absolute path to codesign_allocate
Date: Wed, 28 Dec 2022 15:41:36 +0000
Message-ID: <208120.c1366743166@nixpkgs.nixlore.dev>
In-Reply-To: <208120@nixpkgs.nixlore.dev>
References: <208120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208120#issuecomment-1366743166
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Phew, finally reproduced the original problem after 44mins of building:
```
error: output '/nix/store/0ybgf3i55fmcdm3m3kk4gbqla1f2ahzl-bootstrap-stage2-stdenv-darwin' is not allowed to refer to the following paths:
         /nix/store/fl3sghzfg8jhyx6zggl4cv15jzy2898w-libtapi-1100.0.11
         /nix/store/p5g5cgpzi74z7zwa0s2qfq0dkq9fwfp8-cctools-port-973.0.1
         /nix/store/vdi592m39p8ckb4b8x00c810r14cr8yy-ncurses-6.3-p20220507
```
