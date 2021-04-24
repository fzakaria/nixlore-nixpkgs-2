From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Sat, 24 Apr 2021 19:11:07 +0000
Message-ID: <119904.c826140053@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#issuecomment-826140053
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One problem I ran into, the OCF files used by pacemaker to manage resources (including drbd) were not in the standard OCF directory (`/usr/lib/ocf`).  I'm not sure whether copying/symlinking those files into place should be a part of this PR or the HA SAN module (since they are utilized by pacemaker).

Note: OCF resource interfaces are defined in [ClusterLabs/resource-agents](https://github.com/ClusterLabs/resource-agents), [LINBIT/drbd](https://github.com/LINBIT/drbd), [ClusterLabs/pacemaker](https://github.com/ClusterLabs/pacemaker), and probably more depending how you leverage OCF as a resource interface.  Maybe we should come up with a low-level way of handling OCF.
