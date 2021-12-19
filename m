From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Sun, 19 Dec 2021 21:51:41 +0000
Message-ID: <146084.c997467452@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-997467452
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test seems incorrect. After checking and bisecting, I found `qemu: 6.0.0 -> 6.1.0` 988da51d9c49a1d43fe28a5f92394f5dbc16eede failing the test, while the commit before this one passed the test. I don't think it's the cause of the MTP issue, just the issue of test set.

N.B. This QEMU commit is broken, you need to prepend `makeWrapper` to `nativeBuildInputs` of `qemu` to make it build, and then you'll get the same test failure: `ls: cannot access '/run/user/0/gvfs/*/testFile10M': No such file or directory`.
