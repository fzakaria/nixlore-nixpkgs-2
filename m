From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Wed, 29 Sep 2021 05:04:15 +0000
Message-ID: <135073.c929838559@nixpkgs.nixlore.dev>
In-Reply-To: <135073@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#issuecomment-929838559
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the mds service fails to start

Ah, I see, I wasn't able to reproduce that at first, but after a few rebuilds I managed. It's a race where I think the mds comes up too fast at startup (after the crash simulation) and ends up getting failed by systemd. This is not normally a problem in a cluster where you'd never take all the mons offline and the mds probably wouldn't be co-located with them anyway. Setting the mds' service's `serviceConfig.RestartSec = "5s";` or something like that should alleviate the problem.
