From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Wed, 29 Sep 2021 05:45:10 +0000
Message-ID: <135073.c929854142@nixpkgs.nixlore.dev>
In-Reply-To: <135073@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#issuecomment-929854142
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, the entire test is broken after the crash and does not report it sufficiently. Everything up until that point is good. I will have to take a look at this some other time, but maybe we should get rid of the crash for now.

Notes for self:

- mounts aren't recreated for OSDs on startup (ceph-volume, or some other method missing).
- global ID reclaim security is preventing osd rejoin even with mounts restored
- ???
