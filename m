From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] vault, vault-bin: 1.10.5 -> 1.10.6
Date: Mon, 03 Oct 2022 21:14:52 +0000
Message-ID: <193385.c1266056898@nixpkgs.nixlore.dev>
In-Reply-To: <193385@nixpkgs.nixlore.dev>
References: <193385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193385#issuecomment-1266056898
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to test this on Rosetta, tests fail with:
```
# github.com/hashicorp/vault.test
assertion failed [lr_abi_info.kind == AbiKind::TranslatedCode]: expected ARM LR to be in translated code: lr_abi_kind=0 arm_pc=0x1024391f4 arm_lr=0x102464fe0
(ThreadContextRegisterState.cpp:187 x86_gpr_state_from_arm_state)
FAIL    github.com/hashicorp/vault [build failed]
FAIL
```

Is this a... Rosetta stack trace? Cool.

Anyways, tested and working on aarch64-darwin, and since @risicle tested on x86_64-darwin already, I think this is good to go.
