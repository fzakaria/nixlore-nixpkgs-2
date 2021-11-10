From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ananicy: init at unstable-2021-11-05
Date: Wed, 10 Nov 2021 23:34:36 +0000
Message-ID: <144933.c965839562@nixpkgs.nixlore.dev>
In-Reply-To: <144933@nixpkgs.nixlore.dev>
References: <144933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144933#issuecomment-965839562
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Got the following warnings when using `ananicy-cpp` and looking at `systemctl status ananicy-cpp.service` (`ananicy` seems fine):
> 
> ![2021-11-10_20-11-53-screenshot](https://user-images.githubusercontent.com/844343/141208525-7722e40f-1cad-4e22-929c-5a222d24c1c4.png)
> 
> Not sure if it is a problem, though.

idk whats going on with the cgroups as i already added `enableUnifiedCgroupHierarchy = mkDefault false;` and confirmed i have `systemd.unified_cgroup_hierarchy=0` in my `/proc/cmdline`

as recommended by upstream https://gitlab.com/ananicy-cpp/ananicy-cpp/#cgroups
the relevant code is in https://gitlab.com/ananicy-cpp/ananicy-cpp/-/blob/master/src/platform/linux/cgroups.cpp#L44
