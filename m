From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: add ipset runtime dependency
Date: Tue, 07 Jun 2022 06:14:02 +0000
Message-ID: <176520.c1148238304@nixpkgs.nixlore.dev>
In-Reply-To: <176520@nixpkgs.nixlore.dev>
References: <176520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176520#issuecomment-1148238304
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ this still ends up being something we want.

My understanding is that the default kube-proxy setup uses iptables and doesn't use ipset for anything. That's currently using the iptables-nft version of iptables, and I don't think that changes (other than this removing a warning from being printed).

However, k8s (and k3s) supports running kube-proxy in ipvs mode, which uses ipvs + ipset (and I think uses iptables in a more limited way too?). Some of that's described [here](https://github.com/kubernetes/kubernetes/tree/v1.24.1/pkg/proxy/ipvs#prerequisite).

I haven't switched my k3s cluster to ipvs yet, but I think the way to figure out if this change works correctly would be to run a cluster with ipvs and verify service routing works.

I'll do a little more experimenting and research; thanks for the nudge to verify this more properly!
