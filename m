From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zola: unstable-2021-07-10 -> unstable-2021-07-14
Date: Tue, 20 Jul 2021 17:32:07 +0000
Message-ID: <130569.r710891880@nixpkgs.nixlore.dev>
In-Reply-To: <130569@nixpkgs.nixlore.dev>
References: <130569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130569#pullrequestreview-710891880
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Lets bump this manually for now, because [0.14.0](https://github.com/getzola/zola/releases/tag/v0.14.0) fails to build:
```
   Compiling socket2 v0.4.0
error[E0658]: `match` is not allowed in a `const fn`
   --> /build/zola-0.14.0-vendor.tar.gz/socket2/src/lib.rs:156:9
    |
156 | /         match address {
157 | |             SocketAddr::V4(_) => Domain::IPV4,
158 | |             SocketAddr::V6(_) => Domain::IPV6,
159 | |         }
    | |_________^
    |
    = note: see issue #49146 <https://github.com/rust-lang/rust/issues/49146> for more information

error: aborting due to previous error

For more information about this error, try `rustc --explain E0658`.
error: could not compile `socket2`.
```

Reviewed-by: 0x4A6F <0x4A6F@users.noreply.github.com>
