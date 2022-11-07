From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_11: Fix cross-compilation for i686
Date: Mon, 07 Nov 2022 10:15:00 +0000
Message-ID: <196008.c1305386084@nixpkgs.nixlore.dev>
In-Reply-To: <196008@nixpkgs.nixlore.dev>
References: <196008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196008#issuecomment-1305386084
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2000ae54295e601a08ec13ea5057557a30b9a13a has broken rust-bindgen:
```
% bindgen /tmp/bind.h
/tmp/bind.h:1:10: fatal error: 'stdlib.h' file not found
/tmp/bind.h:1:10: fatal error: 'stdlib.h' file not found, err: true
thread 'main' panicked at 'Unable to generate bindings: ()', src/main.rs:52:36
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
(bind.h just contains `#include <stdlib.h>`.)
