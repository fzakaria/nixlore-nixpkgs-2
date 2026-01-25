From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable `config.strictDepsByDefault = true` by default
Date: Sun, 25 Jan 2026 22:57:25 +0000
Message-ID: <178468.c3797362363@nixpkgs.nixlore.dev>
In-Reply-To: <178468@nixpkgs.nixlore.dev>
References: <178468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178468#issuecomment-3797362363
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI we're 15 packages away from having `strictDeps = true` along the entire path of deriving `stdenv` (on x86_64-linux). it's a fun milestone to target, and it would _significantly_ reduce the rebuild count of applying `strictDepsByDefault = true`. ordered earliest -> last in the stdenv bootstrap path:
- [x] [gnu-config](https://github.com/NixOS/nixpkgs/pull/483771)
- [x] bison
- [x] libxcrypt
- [x] libidn2
- [x] attr
- [x] gzip
- [x] gnused
- [x] acl
- [x] coreutils
- [x] gnumake
- [x] [lzip](https://github.com/NixOS/nixpkgs/pull/483833)
- [x] [gnutar](https://github.com/NixOS/nixpkgs/pull/503199)
- [x] [gnupatch](https://github.com/NixOS/nixpkgs/pull/531562) (a.k.a. `patch`)
- [x] findutils
- [x] diffutils
