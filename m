From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Thu, 19 Nov 2020 00:15:40 +0000
Message-ID: <104094.c730038726@nixpkgs.nixlore.dev>
In-Reply-To: <104094@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#issuecomment-730038726
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also did some more experiments:

 - cri-o works fine with unified cgroups.
 - k3s with docker as container runtime obviously still needs unified cgroups disabled
 - k3s with their bundled containerd doesn't work with cgroupsv2 either

I made sure the unified cgroup hierarchy is disabled in these cases and the tests succeed again.
