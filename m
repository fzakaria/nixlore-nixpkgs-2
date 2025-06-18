From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS boot support is broken for Virtio drives with unassigned serial numbers
Date: Wed, 18 Jun 2025 17:04:08 +0000
Message-ID: <156897.c2985060685@nixpkgs.nixlore.dev>
In-Reply-To: <156897@nixpkgs.nixlore.dev>
References: <156897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156897#issuecomment-2985060685
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason is that, at least at the time I implemented the behaviour, importing from /dev can fail if there's a missing device *and* the device names changed; e.g. if /dev/sdc fails, and /dev/sdd therefore gets relabelled as /dev/sdc, ZFS will attempt to import sdd under the assumption it's the missing device -- and will error out.

Newer version of ZFS use libblkid, and might no longer have this issue.
