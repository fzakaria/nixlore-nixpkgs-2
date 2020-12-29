From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.ceph: test bluestore and ceph-volume
Date: Tue, 29 Dec 2020 18:03:24 +0000
Message-ID: <107822.c752186097@nixpkgs.nixlore.dev>
In-Reply-To: <107822@nixpkgs.nixlore.dev>
References: <107822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107822#issuecomment-752186097
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The single-node test is still testing the "old style" non-LVM volume for osd0. I was originally planning to test ceph-volume with both filestore and bluestore, but I ran into the required separate journal too. Now that I think about it, that shouldn't be pretty easy to add to the single-node test.

The multi-node test is currently only using bluestore because I wanted to test bluestore without the xfs module loaded, and I wasn't sure if I should refactor the node configurations to make them less uniform.

How much do we need to worry about resource usage in these tests? I noticed they weren't blocking nixos-unstable updates from happening when ceph was broken, and I kind of want to write a more thorough / bigger HA cluster test, but I also wouldn't want to decrease the chances of tests getting included in regular hydra runs.
