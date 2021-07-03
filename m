From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Sat, 03 Jul 2021 10:45:31 +0000
Message-ID: <107822.c873386686@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#issuecomment-873386686
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I wasn't aware https://github.com/NixOS/nixpkgs/commit/bfc11c643d9e0bd2d79c5de86d0bddce589b56d0 did land.

In general, it seems the `ceph-volume` commands are way less boilerplate-y, avoiding all the manual state poking in `/var/lib/ceph/osd/$osd-name`.

Maybe this could be rebased, updating `ceph-single-node-bluestore.nix` and `ceph-single-node.nix` to use `ceph-volume`?

It could even join the two files, introducing a `withBluestore` boolean flag - the code seems mostly redundant.
