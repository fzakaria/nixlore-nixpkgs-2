From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Sat, 07 Oct 2023 05:17:07 +0000
Message-ID: <202488.c1751604691@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1751604691
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also excited for networkd, but to temper the enthusiasm above: I have been trying to switch my systems to networkd for about a week now and haven't yet succeeded. I will keep opening PRs and issues as I discover details, but to briefly list what I've been running into:

- If I `switch` or `test` from a scripted configuration to one with `useNetworkd`, I lose all interface connectivity on the target host (for some hosts with non-trivial network configs). This can happen even when a clean boot into the new config works. I haven't yet pinned down the root cause, but I found that some permutation of enabling resolved or `systemd.network.enable` (without `useNetworkd`) triggered the issue. It might also have something to do with `dhcpcd`. Why is this an issue? Because it makes switching more difficult to pull off on systems where lots of rebooting creates too much downtime (like a router or server).

- I found some of my networks were configured nonsensically with `useNetworkd`. See https://github.com/NixOS/nixpkgs/pull/258677 and https://github.com/NixOS/nixpkgs/pull/258695 for fixes.

- I ran into (still undiagnosed) issues with NixOS container connectivity when enabling `useNetworkd`.

- The default services enabled with `useNetworkd` can clash with an existing configuration in unexpected ways. For example, enabling `useNetworkd` on my router broke DNS on my network because the router runs `dnsmasq`, which conflicted with the ports bound by the now-enabled-by-default `resolved`.

Some of these are issues we can fix in nixpkgs, while others are footguns that users should be made aware of prominently in the release notes.

Since there could be myriad problems for existing users, would it make sense to start by enabling `useNetworkd` for new installations (through a `stateVersion` check and/or default config) and see what happens with a broader audience? I suspect most current `useNetworkd` users are competent early adopters.
