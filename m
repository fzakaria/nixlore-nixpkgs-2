From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{firewall, nat}: add a nftables based implementation
Date: Mon, 26 Dec 2022 00:10:18 +0000
Message-ID: <203011.c1364759065@nixpkgs.nixlore.dev>
In-Reply-To: <203011@nixpkgs.nixlore.dev>
References: <203011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203011#issuecomment-1364759065
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Great to see someone working on this! One issue that this probably has, which is inherent to `networking.nftables` is that a restart/reload drops the whole ruleset. AFAIR the iptables-based implementation doesn't have this issue.
> > > This can be worked around in various ways, e.g. just inserting & dropping the relevant chains.
> > > If there's interest in fixing that, I can try to provide a patch/PR for that.
> > 
> > 
> > Maybe we could add an option to remove `flush ruleset` in `networking.nftables`.
> > Then add
> > ```
> > table inet nixos_fw
> > delete table inet nixos_fw
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > at the begining of the firewall.
> 
> An idea would be to add networking.nftables.tables, then users could do something like
> 
> ```
> networking.nftables.tables.nixos_fw = {
>   family = "inet";
>   content = ''
>     chain bla { ... }
>   '';
> };
> ```
> 
> And nixos would then take care of adding the delete statements

PR https://github.com/NixOS/nixpkgs/pull/207758
