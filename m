From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't set NIX_LIB*_IN_SELF_RPATH by default
Date: Sun, 02 Apr 2023 06:34:53 +0000
Message-ID: <223861.c1493245190@nixpkgs.nixlore.dev>
In-Reply-To: <223861@nixpkgs.nixlore.dev>
References: <223861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223861#issuecomment-1493245190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, started on a mips64 host, which can native-compile mips32:

```
nix build -L -f . \
  --arg localSystem '(import ./lib).systems.examples.mipsel-linux-gnu' \
  --extra-extra-platforms mipsel-linux \
  --option sandbox false \
  hello 
```

Needed https://github.com/NixOS/nixpkgs/pull/224325

(I thought I fixed the mips32-seccomp-sandbox-on-mips64-hosts situation, but I guess not... needed `--option sandbox false`).
