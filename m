From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rq: fix compilation by disabling '-Werror'
Date: Sun, 09 May 2021 22:30:46 +0000
Message-ID: <121536.c835912110@nixpkgs.nixlore.dev>
In-Reply-To: <121536@nixpkgs.nixlore.dev>
References: <121536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121536#issuecomment-835912110
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`panic!(error)` actually never causes formatting. What happens with it is related to a rarely-used feature where it accepts a single value of *any* type (not even just strings) to use as the "payload" of the panic. This quirk is being removed/renamed in Rust 2021, which is why a migration warning was added, and you can find the details [here](https://rust-lang.github.io/rfcs/3007-panic-plan.html).

In fact, one of the problems is that the single-argument form never even checks for formatting, so `panic!("{}")` will use the panic message `{}` instead of causing a compile-error like `println!("{}")` does. This is another thing Rust 2021 fixes.

The upshot for us is that the `panic!(error)` in `rq` is fine, since they're still compiling with the 2018 edition. There's no need to maintain this extra patch in the meantime, and it'll be moot when upstream migrates to 2021.

EDIT: There is also now a higher-level explanation at https://blog.rust-lang.org/2021/05/11/edition-2021.html#panic-macro-consistency.
