From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Tue, 30 Mar 2021 16:31:39 +0000
Message-ID: <118066.c810405458@nixpkgs.nixlore.dev>
In-Reply-To: <118066@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#issuecomment-810405458
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [mirage/mirage#969](https://github.com/mirage/mirage/issues/969) [mirage/mirage#1195](https://github.com/mirage/mirage/issues/1195) also make me begin to understand the pkg-config might duplicate functionality for the OCaml -> OCaml case (vs OCaml -> C or C -> OCaml case), and why they thus might want to get rid of it.

Yep, I talked to them on IRC and basically they want to use `dune` for everything in MirageOS 4 including stub libs for the freestanding stuff. That should be no problem as `dune` is pretty well-behaved in my experience. Apparently the use of `pkg-config` was only introduced because `dune` used to automatically pass some “default” `CFLAGS` including `-fPIC`, so they `pkg-config` was introduced as an alternative way of passing `CFLAGS` around
