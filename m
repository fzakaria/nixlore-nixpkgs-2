From: "i-do-cpp" <i-do-cpp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container: Run containers using unified cgroup hierarchy
Date: Sun, 23 Oct 2022 18:53:57 +0000
Message-ID: <196413.c1288175314@nixpkgs.nixlore.dev>
In-Reply-To: <196413@nixpkgs.nixlore.dev>
References: <196413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196413#issuecomment-1288175314
X-GitHub-Login: i-do-cpp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `man systemd-nspawn`, `--setenv`
> Specifies an environment variable to pass to the init process in the container.

This is not what we want.  

The environment variable `SYSTEMD_NSPAWN_UNIFIED_HIERARCHY` is a good find though.  
I'm not sure why `SYSTEMD_NSPAWN_UNIFIED_HIERARCHY=1 systemd-nspawn ...` did not work for you, but adding
`export SYSTEMD_NSPAWN_UNIFIED_HIERARCHY=1` to the following line worked.

https://github.com/NixOS/nixpkgs/blob/405db07799a4778d3dc2a30c67e0e64a50bc14b3/nixos/modules/virtualisation/nixos-containers.nix#L140

Can you reproduce this fix?

PS: A PR fixing this issue would ideally include a regression test (almost like https://github.com/NixOS/nixpkgs/blob/405db07799a4778d3dc2a30c67e0e64a50bc14b3/nixos/tests/containers-names.nix) checking if the container runs with `cgroupsv2`.
