From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/nextcloud: Fix tests, fix broken webdav url
Date: Sat, 29 Jul 2023 10:43:01 +0000
Message-ID: <245357.r1553263797@nixpkgs.nixlore.dev>
In-Reply-To: <245357@nixpkgs.nixlore.dev>
References: <245357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245357#pullrequestreview-1553263797
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I had to guess this is related to the rclone bump in 560dae862f5c903df830e24a3fbef0c7d2008cf5 (the "First broken build" in https://hydra.nixos.org/build/229621017 seems to confirm that), my comments assume that this is the case, but I haven't checked closely.

I'm also wondering if we want to add the nextcloud/basic test to rclone's `passthru.test` because this test not only tests nextcloud as server, but also relies pretty much on rclone. That way we'd spot those issues earlier and we effectively have a regression test for rclone for free :)
