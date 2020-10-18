From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sun, 18 Oct 2020 02:50:21 +0000
Message-ID: <100871.c711108644@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#issuecomment-711108644
X-GitHub-Login: lordcirth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for writing this service. `ipfs` seems to be a hot topic lately, so I'm sure this service will be appreciated +1
> 
> I hope you find my suggestion helpful. Please don't hesitate to ask if anything I have written isn't clear. I'm addition to my comments I have a few questions:
> 
>     * Do you know if upstream provides a `systemd` unit at all?
> 
>     * Have you considered any `systemd` hardening on this service?
> 
>     * Are any firewall holes required for proper operation?
> 
>     * Does this program take a configuration file at all?

Thank you for your feedback! 
- Upstream does not provide a .service file
- I have not yet done any hardening, besides ensuring it runs as "ipfs". What kind of hardening would you consider?
- It will require firewall exceptions to be added, yes
- "ipfs-cluster-service init" creates $IPFS_CLUSTER_PATH/service.json automatically; the only mandatory option is "--consensus", with --peers and the secret covering the common uses

Thanks for pointing out the problem with readFile; git grepping nixpkgs, I see that duplicity uses EnvironmentFile = cfg.secretFile to have systemd read the secret at runtime.
