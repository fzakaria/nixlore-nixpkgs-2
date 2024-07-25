From: "jbury" <jbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager's nm-online kills nixos-rebuild
Date: Thu, 25 Jul 2024 20:03:45 +0000
Message-ID: <180175.c2251302776@nixpkgs.nixlore.dev>
In-Reply-To: <180175@nixpkgs.nixlore.dev>
References: <180175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180175#issuecomment-2251302776
X-GitHub-Login: jbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Big if true.
> 
> That feels like something that should be solvable using a few systemd Before/After directives in the right places.
> 
> Though tailscaled.service already contains
> 
> ```
> After=network-pre.target NetworkManager.service systemd-resolved.service
> ```
> 
> IIRC `After` should be applied in reverse when stopping/restarting.

Just to add a +1 to the tailscale discussion - I did not have this issue at all prior to installing tailscale, and now have it any time a rebuild needs to restart NetworkManager.
