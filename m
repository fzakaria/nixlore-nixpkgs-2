From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: 0.8.2 -> 0.8.13
Date: Thu, 03 Mar 2022 20:05:19 +0000
Message-ID: <160957.c1058435992@nixpkgs.nixlore.dev>
In-Reply-To: <160957@nixpkgs.nixlore.dev>
References: <160957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160957#issuecomment-1058435992
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems that `solc.passthru.tests` fails ([log](https://logs.nix.ci/?key=nixos/nixpkgs.160957&attempt_id=4cb76c41-7a0c-4de3-a23d-43d75c2d5cc0))?
> 
> ```
> Testing Python scripts...(B
> ..........................................................
> ----------------------------------------------------------------------
> Ran 58 tests in 0.010s
> OK
> Testing LSP...(B
> ./scripts/tests.sh: line 87: ./scripts/../scripts/test_solidity_lsp.py: No such file or directory
> builder for '/nix/store/ygmzlfc7kd9dvm28ih60g5fylvrwv7yi-solc-0.8.12.drv' failed with exit code 127
> error: build of '/nix/store/ygmzlfc7kd9dvm28ih60g5fylvrwv7yi-solc-0.8.12.drv' failed
> ```

Looks like it's an upstream issue. The specified file does not exist (relevant commit: https://github.com/ethereum/solidity/commit/927b24df1f37cdffc794a74081cfb37d01d47c17), but judging by the CircleCI config, it should be pointing to `test/lsp.py`. Could be a good idea to patch it upstream if this is indeed the case.
