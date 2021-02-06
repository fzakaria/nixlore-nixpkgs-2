From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sat, 06 Feb 2021 20:08:26 +0000
Message-ID: <112110.c774535959@nixpkgs.nixlore.dev>
In-Reply-To: <112110@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#issuecomment-774535959
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built OK for me on NixOS but literally the first request I made caused a panic:
```console
$ RUST_BACKTRACE=1 ./result/bin/ht-rs -v https://ipinfo.io/json
GET /json HTTP/1.1
accept: */*
accept-encoding: gzip, deflate
connection: keep-alive
host: ipinfo.io

HTTP/2.0 400 Bad Request
content-length: 1555
content-type: text/html; charset=UTF-8
date: Sat, 06 Feb 2021 20:10:12 GMT
referrer-policy: no-referrer
x-google-gfe-backend-request-cost: 31.692789607646453
x-google-gfe-load-report: utilization_percent: 31.69279 queries_per_second: 9922 errors_per_second: 0

thread 'main' panicked at 'called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Body, source: hyper::Error(Body, Error { kind: Proto(PROTOCOL_ERROR) }) }', src/printer.rs:183:79
stack backtrace:
   0: rust_begin_unwind
   1: core::panicking::panic_fmt
   2: core::result::unwrap_failed
   3: ht::main::{{closure}}
   4: std::thread::local::LocalKey<T>::with
   5: tokio::runtime::enter::Enter::block_on
   6: tokio::runtime::thread_pool::ThreadPool::block_on
   7: tokio::runtime::Runtime::block_on
   8: ht::main
note: Some details are omitted, run with `RUST_BACKTRACE=full` for a verbose backtrace.
```
Dunno if this is related to the ht tool itself or the packaging.

Edit: Seems unrelated to the package, is probably a manifestation of https://github.com/ducaale/ht/issues/13.
