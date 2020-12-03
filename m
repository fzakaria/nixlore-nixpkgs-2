From: "ztzg" <ztzg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Thu, 03 Dec 2020 17:03:59 +0000
Message-ID: <104889.c738141611@nixpkgs.nixlore.dev>
In-Reply-To: <104889@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#issuecomment-738141611
X-GitHub-Login: ztzg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Something like `preCheck = "rm t/35_log.t";` is imho preferable to `doCheck=false;`, if possible, so we have a way of catching issues when there are updates to perl or dependencies.

Done.  (Well, removed `t/35_log.t`—which is is the one I saw failing.  But you also observed `t/30_connect.t` and `t/45_class.t` failures on Darwin; I did not do anything about those.)

> * Fetching from `https://github.com/mark-5/p5-net-zookeeper` looks legit to me, it is referenced from `https://metacpan.org/pod/Net::ZooKeeper`.

Okay, I left that one in, labeled with version "0.42pre."

> * It would be great to include tests for `perlPackages.NetZooKeeper` against a zookeeper instance in nixos/tests/zookeeper.nix too, I'm not familiar with ZooKeeper but have created a  test code snippet  that can be added if you like, otherwise I can do a separate PR once this is one is merged.

Done.  (I have also added a `get`.)

I have tried using `.succeed()` instead of `.wait_until_succeeds()`, but that led to spurious failures with -4, `ZCONNECTIONLOSS`.  (That Perl binding is a bit raw, and does not wait for the connection to be established before it tries and fires the `create` RPC.)  A `sleep(1)`  would help, but is undesirable for other reasons.  (Really, the only truly reasonable solution would be to improve the module.)  Oh well…
