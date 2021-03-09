From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Tue, 09 Mar 2021 06:35:18 +0000
Message-ID: <115167.c793455133@nixpkgs.nixlore.dev>
In-Reply-To: <115167@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#issuecomment-793455133
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are _lots_ of warnings when `as` goes via `cctools` rather than via a wrapper that does:

```sh
exec clang -x assembler -integrated-as -c "$@"
```

GCC build for example (the log tail has plenty of example warning lines):

> killed after writing more than 67108864 bytes of log output

* https://hydra.nixos.org/build/138549626/nixlog/1/tail

Not sure if it's a limitation of the jobset for #105026 or a general one. If it's the latter, it sounds like a problem.
