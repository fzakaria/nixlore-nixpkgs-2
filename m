From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Wed, 02 Dec 2020 11:42:24 +0000
Message-ID: <104889.c737178213@nixpkgs.nixlore.dev>
In-Reply-To: <104889@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#issuecomment-737178213
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the meantime, I have pushed a new iteration with fetches the current tip of his `master` branch, and while it makes integration easier, I don't have high hopes wrt. tests—as I just saw it (sporadically) fail `t/35_log.t` on my workstation.

Hey @ztzg  !

- Something like `preCheck = "rm t/35_log.t";` is imho preferable to `doCheck=false;`, if possible, so we have a way of catching issues when there are updates to perl or dependencies.

- Fetching from `https://github.com/mark-5/p5-net-zookeeper` looks legit to me, it is referenced from `https://metacpan.org/pod/Net::ZooKeeper`.

- It would be great to include tests for `perlPackages.NetZooKeeper` against a zookeeper instance in nixos/tests/zookeeper.nix too, I'm not familiar with ZooKeeper but have created a  test code snippet  that can be added if you like, otherwise I can do a separate PR once this is one is merged.

```
let
  perlEnv = pkgs.perl.withPackages (p: [p.NetZooKeeper]);

...

    server.wait_until_succeeds(
        "${perlEnv}/bin/perl -E 'use Net::ZooKeeper qw(:acls); $z=Net::ZooKeeper->new(q(localhost:2181));$z->create(qw(/perl foo acl), ZOO_OPEN_ACL_UNSAFE) || die $z->get_error()'"
    )


```
