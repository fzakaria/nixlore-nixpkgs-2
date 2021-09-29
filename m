From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Wed, 29 Sep 2021 16:04:17 +0000
Message-ID: <135073.c930316983@nixpkgs.nixlore.dev>
In-Reply-To: <135073@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#issuecomment-930316983
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> mounts aren't recreated for OSDs on startup (ceph-volume, or some other method missing).

That's odd, given that `ceph -s` shows `HEALTH_OK` after the crash. I reordered the checks a bit to make that clearer.

Oh yeah, we manually mount `/dev/vdb`, which obviously doesn't happen after the crash. We'd need a specialisation/rebuild for that to work.
