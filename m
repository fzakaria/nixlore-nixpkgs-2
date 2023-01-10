From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 10 Jan 2023 02:41:04 +0000
Message-ID: <209870.c1376647832@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1376647832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: output '/nix/store/9izlbv2sxyz11qp57sjahc1cj4s2nzvg-stdenv-linux' is not allowed to refer to the following paths:
         /nix/store/4b30jk1h42q5qs71l4sbv8cr3hnxdys4-bootstrap-tools
         /nix/store/h24pa4iifjij8g3grg2rwp29z3vhdypq-gcc-boot1-11.3.0-lib
         /nix/store/kvjzg5xf51niicmw9fndxws1akgz21p4-bootstrap-stage0-glibc-bootstrap
         /nix/store/lan2w3ab1mvpxj3ppiw2sizh8i7rpz7s-busybox
```

Working on this (`x86_64`-only issue; does not occur on `powerpc64le`).  This is why I don't like [bypassing the `disallowedRequisites` check](https://github.com/NixOS/nixpkgs/pull/209055#pullrequestreview-1240256395).
