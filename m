From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Fri, 11 Aug 2023 13:05:56 +0000
Message-ID: <229627.c1674763331@nixpkgs.nixlore.dev>
In-Reply-To: <229627@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#issuecomment-1674763331
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. The new system rules do not work, as no `system-fw.json` is present at `/etc/opensnitchd/system-fw.json`. Though I am unsure whether this is deemed important for the nixos use-case.
> 
> Since the missing system-fw.json file results in errors in the daemon log, I placed the file into the desired directory. For now the file is not configurable.
> 

I tested it, but I think this should reverted. Unlike the Application rules, which are each placed in separate files, the system level rules are constrained to a single File.
This means that with the readonly store symlink, you are stuck with the default settings.

Perhaps as a compromise add a copy of the file, if it doesn't exist yet at system activation?
Though that could be done in a follow up PR.

> > ```
> > 2. The used firewall in `services.opensnitch.settings.Firewall` should be set according to `networking.nftables.enable` to either `"iptables"` or `"nftables"`.
> > ```
> 
> I thought we already moved to nftables by default since switching to iptables-nftables-compat? #81172

A casual glance at that PR, suggests that only the backend was switched to `nftables` which is used by a `iptables` frontend. (With the `iptables-legacy` package using `iptables` for Backend and Frontend, and the `nftables` using `nftables` for both).

Having tested with `networking.nftables.enable` set to true and false, opensnitch continues to work without issue.
