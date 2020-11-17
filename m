From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Tue, 17 Nov 2020 21:37:56 +0000
Message-ID: <104094.r532833649@nixpkgs.nixlore.dev>
In-Reply-To: <104094@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#pullrequestreview-532833649
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have this in my config: 
```
boot.kernelParams = (if config.virtualisation.docker.enable then [] else [ "cgroup_no_v1=all" "systemd.unified_cgroup_hierarchy=yes" ]);
```

> maybe we should automatically specify this for the docker services?

Yes, adding `"systemd.unified_cgroup_hierarchy=0` if docker is enabled might make sense, at least as long as docker doesn't support cgroupv2.
We probably should add link to the upstream tracking issues.

It seems it's supported in runc: https://github.com/opencontainers/runc/issues/2315#issuecomment-700423212 and should be supported in docker 20, which was "not officially released yet, and its ETA still unpublished" in September 2020: https://github.com/moby/moby/issues/40360#issuecomment-699867043
