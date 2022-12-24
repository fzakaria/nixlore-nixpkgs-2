From: "frprm" <frprm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs for ~ 90s waiting for s6-svscan
Date: Sat, 24 Dec 2022 10:23:21 +0000
Message-ID: <182916.c1364504677@nixpkgs.nixlore.dev>
In-Reply-To: <182916@nixpkgs.nixlore.dev>
References: <182916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182916#issuecomment-1364504677
X-GitHub-Login: frprm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been experiencing the same issue. It appears some containers make use of [s6-overlay](https://github.com/just-containers/s6-overlay) which is where the process `s6-svscan` comes from...

After applying [the solution shared in this thread on Discourse](https://discourse.nixos.org/t/docker-hanging-on-reboot/18270/5), I'm no longer experiencing this issue.

The solution I applied is: set `virtualisation.docker.liveRestore = false`.
