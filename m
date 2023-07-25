From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.1 -> 0.25.0
Date: Tue, 25 Jul 2023 18:07:57 +0000
Message-ID: <240925.c1650305591@nixpkgs.nixlore.dev>
In-Reply-To: <240925@nixpkgs.nixlore.dev>
References: <240925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240925#issuecomment-1650305591
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this commit broke `pkgsCross.aarch64-multiplatform.p11-kit` in `master` as:

```
$ nix build --no-link -f. pkgsCross.aarch64-multiplatform.p11-kit
...
checking for strerror_r... yes
configure: error: in `/build/source':
configure: error: cannot run test program while cross compiling
See `config.log' for more details
```
