From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: assert isLinux to avoid eval error on darwin
Date: Wed, 03 Mar 2021 13:35:49 +0000
Message-ID: <114974.c789718204@nixpkgs.nixlore.dev>
In-Reply-To: <114974@nixpkgs.nixlore.dev>
References: <114974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114974#issuecomment-789718204
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, what's wrong with checking supportedPlatforms *before* checking build inputs? Not sure if I'm missing something, but this evaluates perfectly fine:

```
$ nix-instantiate --argstr system 'x86_64-darwin' -A strace.meta.platforms --eval --strict
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "mipsel-linux" "i686-linux" "x86_64-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" ]
```
