From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vpp: init at 23.06
Date: Tue, 24 Oct 2023 22:15:32 +0000
Message-ID: <256601.r1695966362@nixpkgs.nixlore.dev>
In-Reply-To: <256601@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601#pullrequestreview-1695966362
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Just a quick skimming of the vpp derivation.

I think you should also add options to make the DPDK/rdma-core/srtp plugins optional, as they are not always required or desired.
For example, if you have Mellanox cards, they work with both DPDK/rdma-core.

If you're just using virtio/tap devices, you might not want either.

Since VPP is modular, maybe packaging them individually (after building them together? I don't recall how free-standing the build process for them is) is possible, but that's probably non-trivial.
I'd love a `plugins = with pkgs.vppPlugins; [ dpdk linux_nl linux_cp ];`, though.
