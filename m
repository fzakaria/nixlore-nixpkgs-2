From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Fri, 21 Jul 2023 07:47:22 +0000
Message-ID: <234672.c1645148949@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1645148949
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg is getting two tests failure
```
---- core::if_block::tests::eval_if stdout ----
thread 'core::if_block::tests::eval_if' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', crates/smtp/src/core/if_block.rs:248:62
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
---- outbound::dane::verify::test::dane_test stdout ----
thread 'outbound::dane::verify::test::dane_test' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }', crates/smtp/src/outbound/dane/verify.rs:223:53
```
one of the failures seems to originate from https://github.com/stalwartlabs/mail-server/blob/main/crates/smtp/src/outbound/dane/verify.rs#L223
Do the tests expect a certain file structure ? Should I run something in the pre test phase to make sure the expected file structure is there ?
@mdecimus
