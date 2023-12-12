From: "fionera" <fionera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 18:34:42 +0000
Message-ID: <232490.c1852598036@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#issuecomment-1852598036
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course we would be very happy to work together with the upstream maintainers (feel free to contact me on matrix about this any time)

Already done :smile: 

> to improve the interface between Nix(OS) and NetMeta, assist with building the container images using Nix, and building an improved single node deployment solution within the NetMeta repo. 

The current idea is to migrate NetMeta away from Bazel an build the containers with Nix. Additionally the application should be seperated from the deployment, e.g. a monorepo-ish setup with the application and then example deployments for nix, k3s, normal k8s, docker-compose or whatever floats your boat.

> The in-tree NixOS module is a separate thing that is not in conflict with this, but we want it for the predictable security updates and not using a pinned nixpkgs, which is simply not possible with this much integration without an in-tree module.

I see this issue, but I would also propose to wait for a refactor of NetMeta to have a proper interface. Currently there are lots of hacks that will break as soon as e.g. the Clickhouse deployment inside NetMeta changes.
