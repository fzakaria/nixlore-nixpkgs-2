From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Mon, 09 Oct 2023 12:00:36 +0000
Message-ID: <257225.r1664295568@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#pullrequestreview-1664295568
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems like the script in `$out/lib/ejabberd-23.04/priv/bin/captcha.sh` relies on image magic being in PATH. Could you patch or wrap it?

---

Seems like the dep thingy may be flaky. I got this error on one of my remote builders, but not when i ran it locally
```
ejabberd-deps> Cloning into 'jose'...
ejabberd-deps> error: RPC failed; curl 55 Failed sending data to the peer
ejabberd-deps> fatal: expected flush after ref listing
ejabberd-deps> ERROR: sh(git clone -n https://github.com/potatosalad/erlang-jose jose)
ejabberd-deps> failed with return code 128 and the following output:
ejabberd-deps> Cloning into 'jose'...
ejabberd-deps> error: RPC failed; curl 55 Failed sending data to the peer
ejabberd-deps> fatal: expected flush after ref listing
ejabberd-deps> 
ejabberd-deps> ERROR: 'get-deps' failed while processing /build/ejabberd-23.04: rebar_abort
```
This random error is however not that actionable.

---

Result of `nixpkgs-review pr 257225` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ejabberd
