From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/podman: Add zfs to wrapper if enabled
Date: Fri, 25 Mar 2022 03:07:43 +0000
Message-ID: <165725.c1078608697@nixpkgs.nixlore.dev>
In-Reply-To: <165725@nixpkgs.nixlore.dev>
References: <165725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165725#issuecomment-1078608697
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For `podman` use outside this module `zfs` would need to be added there anyway so it should be done in the `podman` module and not here.

Your comment reminded me that there is also a service providing a Docker-compatible API which also needs to be fixed.

But still, `zfs` also has to be added here because podman is daemonless. Using podman interactively works fine because `zfs` is already in the system PATH.
