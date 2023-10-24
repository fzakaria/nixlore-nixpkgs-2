From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 24 Oct 2023 06:28:32 +0000
Message-ID: <232490.c1776605617@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#issuecomment-1776605617
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking at my work 🙂 

> Perhaps it would make more sense for some of this to instead be maintained in the NetMeta repo, with a separate Cue target which only (lazily) renders the parts that the Nix deployment cares about?

The separate Cue target with a more defined interface would of course be very welcome, and then it can be consumed by the NixOS module. I don't see it as a requirement though.
I'm positive that I can figure out breakages of the interface with NetMeta soon enough, if and when it breaks. (It is really just taking single files out of k8s container descriptions.)

> It also relies on the nixpkgs versions of ClickHouse and goflow2 sufficiently matching the ones we ship, and while the stars currently happen to align perfectly, it is not guaranteed. For example, we make extensive use of ClickHouse features and ClickHouse frequently ships incompatible changes, new features and/or regressions.

I am very aware of the possible breakages that could arise in the future with dependency versions. Generally we will attempt to participate in upstream (goflow2, ClickHouse) discussion if there are _unexpected_ breakages.
As long as NetMeta does not fall more than a year behind any breaking ClickHouse changes, it should be doable.

Let's say hypothetically if there was a Nix flake in the NetMeta repository. Then there would be a pinned ClickHouse version packaged within the NetMeta repository too. This means security updates of the underlying ClickHouse (which contains a vendored openssl!) are not coming from the normal OS updates.
It's the question of viewing NetMeta as an appliance, vs seeing it as a program packaged for a distribution. There is no universal solution to this, since it is a tradeoff between getting OS updates and 'just works out of the box'.
In this case, I don't mind putting in some extra effort to achieve and maintain the integrated Distro approach, and I would argue other NixOS users care about this too because otherwise they would just press the 'deploy' button on the k8s based appliance.
