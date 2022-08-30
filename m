From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: support HA cluster
Date: Tue, 30 Aug 2022 05:13:02 +0000
Message-ID: <182085.c1231150022@nixpkgs.nixlore.dev>
In-Reply-To: <182085@nixpkgs.nixlore.dev>
References: <182085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182085#issuecomment-1231150022
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confusingly enough, there's two ways to build HA clusters with k3s.

There's the method this issue talks about, where you launch one server with `--cluster-init`, and then a second one is joined, and then there's the more "normal" k8s way of having two servers share the datastore and leader elect that way.

The k3s docs call this out as [HA with embedded DB](https://rancher.com/docs/k3s/latest/en/installation/ha-embedded/), and [HA with external DB](https://rancher.com/docs/k3s/latest/en/installation/ha/).

I've used the HA with external DB method to rotate masters on my cluster, and that's worked fine, but that's just because I'm using an existing etcd not managed by k3s... so I think that bit works without us having to do anything.

Streamlining the embedded HA setup sounds great, thanks a ton for filing this issue and making a PR!
