From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 24 Oct 2023 12:01:04 +0000
Message-ID: <232490.c1777071204@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#issuecomment-1777071204
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The separate Cue target with a more defined interface would of course be very welcome, and then it can be consumed by the NixOS module. I don't see it as a requirement though. I'm positive that I can figure out breakages of the interface with NetMeta soon enough, if and when it breaks. (It is really just taking single files out of k8s container descriptions.)

As long as you're okay with that maintenance burden, I don't see a problem. 
 
> I am very aware of the possible breakages that could arise in the future with dependency versions. Generally we will attempt to participate in upstream (goflow2, ClickHouse) discussion if there are _unexpected_ breakages. As long as NetMeta does not fall more than a year behind any breaking ClickHouse changes, it should be doable.

goflow2 is very stable (it does one very simple thing). ClickHouse changes and/or breaks things frequently and we had to pin to specific versions many times in the past, either because there was a regression or because we wanted to use a new feature that old versions didn't have.

For instance, look at all the changes we had to do after upgrading to 23.2:

- https://github.com/monogon-dev/NetMeta/commit/a803670ae2a48843ddde0fe2eb96c5e3b4f3af2a
- https://github.com/monogon-dev/NetMeta/commit/6d550ae5cbb2f36e24df14f8c1d969eb1a96c263
- https://github.com/monogon-dev/NetMeta/commit/9e959c4f80af520a4b276e19cb098d8d529f23d1
- https://github.com/monogon-dev/NetMeta/commit/3e5c7085bb0d2e81d1c908f94292355d5c662746
- https://github.com/monogon-dev/NetMeta/commit/2bab7d91da7c8fd97e8a414989f42c8b8dfd2b69

Now imagine the situation where nixpkgs had upgraded to 23.2 (or vice versa). How would you handle these without ensuring that it happens in lockstep with the NetMeta main repo?

At one point, we even had to pin goose (which is unbundled in this module as well):

- https://github.com/monogon-dev/NetMeta/issues/112

> Let's say hypothetically if there was a Nix flake in the NetMeta repository. Then there would be a pinned ClickHouse version packaged within the NetMeta repository too. This means security updates of the underlying ClickHouse (which contains a vendored openssl!) are not coming from the normal OS updates. It's the question of viewing NetMeta as an appliance, vs seeing it as a program packaged for a distribution. There is no universal solution to this, since it is a tradeoff between getting OS updates and 'just works out of the box'. In this case, I don't mind putting in some extra effort to achieve and maintain the integrated Distro approach, and I would argue other NixOS users care about this too because otherwise they would just press the 'deploy' button on the k8s based appliance.

The only way I see this working long-time is to maintain what is essentially a nixpkgs-specific fork of NetMeta whenever there are major incompatible changes, which doesn't sound ideal?

I feel like moving NetMeta to a Nix base altogether would be a better outcome. We're not particularly fond of NetMeta's current set of opaque binary dependencies and we've been considering moving the whole repo to Nix for quite some time. If we end up doing that, it would pin a specific nixpkgs version and maintain compatibility with that.

Supporting both k8s and NixOS standalone deployment targets also sounds desirable to me.
