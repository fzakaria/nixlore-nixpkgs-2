From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 13:55:26 +0000
Message-ID: <232490.c1852084880@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#issuecomment-1852084880
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me summarize the state of this again:

As Johann described, we maintain the ClickHouse LTS branch for use with NetMeta. I plan to backport this to 23.11 with a warning on the ClickHouse LTS branch, that it is not supported for the entirety of the release cycle.
The assumption is that before the EOL of ClickHouse 23.3, NetMeta will have been updated to work with a newer branch. 
For users of the NetMeta module, the warning about ClickHouse 23.3 will be hidden, since we assume that they will receive a backport of an updated NetMeta version when it is ready.
In case NetMeta does not get updated in time for the ClickHouse 23.3 EOL, it would be marked as insecure.

Of course we would be very happy to work together with the upstream maintainers (feel free to contact me on matrix about this any time) to improve the interface between Nix(OS) and NetMeta, assist with building the container images using Nix, and building an improved single node deployment solution within the NetMeta repo. The in-tree NixOS module is a separate thing that is not in conflict with this, but we want it for the predictable security updates and not using a pinned nixpkgs, which is simply not possible with this much integration without an in-tree module.
