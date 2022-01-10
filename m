From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_fetchCargoTarball_fails_with_=E2=80=9Cgzip:_Cannot_exec:_No?= =?utf-8?q?_such_file_or_directory=E2=80=9D?=
Date: Mon, 10 Jan 2022 20:07:02 +0000
Message-ID: <153774.c1009299088@nixpkgs.nixlore.dev>
In-Reply-To: <153774@nixpkgs.nixlore.dev>
References: <153774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153774#issuecomment-1009299088
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you share contents of your `nix --experimental-features nix-command show-config | grep sandbox-paths`?

It shows

```
sandbox-paths = /bin/sh=/nix/store/hf35v6q12njd5izn5qsd85r67rc6c78q-busybox-static-x86_64-unknown-linux-musl-1.34.1/bin/busybox
```

but I now realize, this is not the relevant part, because even though `nix` may be using the right path, `nix-daemon` is not! It turns out, I should use a `nix-daemon` from the Nix store and not from my distribution package, see also https://github.com/NixOS/nixpkgs/pull/154030#issuecomment-1009295290. So this is really a bug in my distribution’s Nix package and not in Nixpkgs itself.

Mystery solved, thanks for your help everybody!
