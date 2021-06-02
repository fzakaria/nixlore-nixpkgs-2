From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.27 -> 0.3.30
Date: Wed, 02 Jun 2021 02:19:38 +0000
Message-ID: <125311.c852660738@nixpkgs.nixlore.dev>
In-Reply-To: <125311@nixpkgs.nixlore.dev>
References: <125311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125311#issuecomment-852660738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That introduces a new lib ↔ jack cycle (through out) but that is just in a comment so we can probably expunge that:

```
$ rg -a /nix/store/b91fjjl21sga7myhia0y8kv1lxh513v5-pipewire-0.3.28 /nix/store/g6pciprhl061a1cwj2xr84ig1f55wb5c-pipewire-0.3.28-lib
/nix/store/g6pciprhl061a1cwj2xr84ig1f55wb5c-pipewire-0.3.28-lib/lib/share/pipewire/pipewire.conf
119:            #    /nix/store/b91fjjl21sga7myhia0y8kv1lxh513v5-pipewire-0.3.28/bin/pipewire-media-session
223:    #{ path = "/nix/store/b91fjjl21sga7myhia0y8kv1lxh513v5-pipewire-0.3.28/bin/pipewire-media-session"  args = "" }
230:    #{ path = "/nix/store/b91fjjl21sga7myhia0y8kv1lxh513v5-pipewire-0.3.28/bin/pipewire" args = "-c pipewire-pulse.conf" }
```
