From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Wed, 12 May 2021 21:58:59 +0000
Message-ID: <121536.c840122667@nixpkgs.nixlore.dev>
In-Reply-To: <121536@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#issuecomment-840122667
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Too soon... build now fails :(

```
error: builder for '/nix/store/sd06xgz7kanp6p56783z69sd55vgyawd-rq-1.0.2.drv' failed with exit code 101;
       last 10 log lines:
       > 173 |             Err(error) => std::panic::panic_any(error),
       >     |                           ^^^^^^^^^^^^^^^^^^^^^^
       >
       > error: aborting due to previous error
       >
       > error: could not compile `record-query`
       >
       > To learn more, run the command again with --verbose.
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
```

Edit: probably a simple typo, building again now.

That changed it to just a warning, although it does say that it's not accepted in rust 2021 anymore.

```
rq> warning: panic message is not a string literal
rq>    --> src/value/avro.rs:173:34
rq>     |
rq> 173 |             Err(error) => panic!(error),
rq>     |                                  ^^^^^
rq>     |
rq>     = note: `#[warn(non_fmt_panic)]` on by default
rq>     = note: this is no longer accepted in Rust 2021
rq> help: add a "{}" format string to Display the message
rq>     |
rq> 173 |             Err(error) => panic!("{}", error),
rq>     |                                  ^^^^^
rq> help: or use std::panic::panic_any instead
rq>     |
rq> 173 |             Err(error) => std::panic::panic_any(error),
rq>     |                           ^^^^^^^^^^^^^^^^^^^^^^
rq> warning: 1 warning emitted
```
