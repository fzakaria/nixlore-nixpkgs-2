From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Tue, 14 Dec 2021 19:20:54 +0000
Message-ID: <105315.c993901885@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-993901885
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 0.3.2 update chokes reproducibly on a test:
```
---- plugins::vimeo::tests::evaluate stdout ----
thread '<unnamed>' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 98, kind: AddrInUse, message: "Address already in use" }', src/plugins/vimeo.rs:124:56
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
thread 'plugins::vimeo::tests::evaluate' panicked at 'called `Result::unwrap()` on an `Err` value: reqwest::Error { kind: Request, url: Url { scheme: "http", host: Some(Ipv4(127.0.0.1)), port: Some(28286), path: "/videos/53603603", query: None, fragment: None }, source: hyper::Error(Connect, ConnectError("tcp connect error", Os { code: 111, kind: ConnectionRefused, message: "Connection refused" })) }', src/plugins/vimeo.rs:135:64


failures:
    plugins::vimeo::tests::evaluate

test result: FAILED. 54 passed; 1 failed; 2 ignored; 0 measured; 0 filtered out; finished in 22.39s
```
