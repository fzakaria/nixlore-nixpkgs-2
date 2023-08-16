From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Wed, 16 Aug 2023 07:13:03 +0000
Message-ID: <248592.c1680083816@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1680083816
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. I would focus on the following question:

rule out `psmisc` and get more confidence it's the problem of the build environment

For that I suggest running 10 rebuilds at `psmisc` patch and before `psmisc` patch:

At:

```
$ nix build --no-link github:NixOS/nixpkgs/pull/248592/merge#rng-tools; for i in `seq 1 10`; do nix build --no-link github:NixOS/nixpkgs/pull/248592/merge#rng-tools --rebuild; done
```

Before:

```
$ nix build --no-link github:NixOS/nixpkgs/e6e55010858023a048cf36b4dd422a483878a581#rng-tools; for i in `seq 1 10`; do  nix build --no-link github:NixOS/nixpkgs/e6e55010858023a048cf36b4dd422a483878a581#rng-tools --rebuild; done
```

In both cases can you cont and report how many times the build failed?
