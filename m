From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireguard add endpointFile option
Date: Tue, 07 Mar 2023 19:20:19 +0000
Message-ID: <219618.c1458697479@nixpkgs.nixlore.dev>
In-Reply-To: <219618@nixpkgs.nixlore.dev>
References: <219618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219618#issuecomment-1458697479
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to respond to these out of order:
> 
> > Also, if you want to provide this completely at runtime, I would argue this might be beyond this module's scope and maybe we should check if wireguard in systemd-networkd support or not this usecase?
> 
> The answer for this depends:
> 
> 1. From the perspective of the configuration available in the network file, the answer is no: the endpoint is [only configurable as a constant](https://manpages.ubuntu.com/manpages/kinetic/man5/systemd.netdev.5.html#%5Bwireguardpeer%5D%20section%20options).
> 2. From the perspective of "is networkd designed to handle dynamic situations", the answer is yes: that's that the `/run/systemd/network/` [volatile directory is intended for](https://lists.freedesktop.org/archives/systemd-devel/2021-April/046379.html).
>  
> > First, there is a mention of changing IPs and DNS resolution, why the set of dynamicEndpointRefresh options not enough for this usecase?
> 
> I mean dynamic ip address as in "my ISP changes my assigned ipv4 every month", and having a file to write that (which triggers a refresh of networkd) is a workflow that would work well for me. I consider this to be a mostly-secondary concern, the primary concern is to respect people's request for privacy with my desire to have a public backup of my config on github for potential disaster recovery :)

Thank you for the long exposition of the motivations, it's really helpful to understand where you're coming from.

> > Second, endpoint not ending up in public configuration, it seems to me that this is a completely different matter. Why not doing something like `builtins.readFile ./endpoint.txt` and not checking in the `endpoint.txt` file?
> 
> I consider this to be an anti-pattern; I lost a computer recently that was configured using this pattern (have a secrets folder in `.gitignore`), and had I not been able to recover the hard drive I would have had a much harder time recovering. I've migrated to `sops-nix` in my current dotfiles, and I've used NixOps historically, both of which use files deployed to `/run/secrets` as the common mechanism for secrets management. The change here was relatively small, so I made it locally and wanted to see if there was interest in maintaining up upstream.
> 
> (I'm using flakes, which [broke support](https://github.com/NixOS/nix/issues/5260) for `git-crypt`, so that option is out of the window).

It seems to me this feature is built out of piling on the top of workarounds and workarounds because sanctioned ways to do things are not working as intended, alas.

I do not have authority to say no to a change, that being said, accepting such a change means that similar change in similar areas are fair game and I certainly do not want multiplication of similar options to work around similar problems, hence my question (and the fact I am not really in favor of).

> Here's the kicker: If this contribution doesn't meet the quality bar,

First of all, there's no quality bar beyond the one that reviewers put efforts into asking you to get the PR to and I do think it is possible to make the PR in good shape.

This is more of an architecture design problem.

It seems like the usecase is better covered by manual invocations of `wg set xx endpoint yy` somewhat, but again, I get it that it's a bit annoying to inject stuff manually and all.

> I'm perfectly happy to maintain this fork of upstream locally. I hadn't realized that the `/run/systemd/network` directory existed for this sort of use-case, so I might just change tack and do that. Let me know if you think this is out of scope for what this package is doing, or if there's anything you want/need from me in case you do want it.

Honestly, I feel like this is a OK-change because it's quite small and you could make it so that static endpoint could be turned into endpointFile by writing a path in the Nix store and endpointFile could exist without any concern regarding the mutual exclusive logic because it would fail for redefinition.

It is just I am not in favor of it, but this is a weak opinion.
