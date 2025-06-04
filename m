From: "nobodyinperson" <nobodyinperson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyterhub: add automatic migrations
Date: Wed, 04 Jun 2025 22:08:09 +0000
Message-ID: <254013.c2941710607@nixpkgs.nixlore.dev>
In-Reply-To: <254013@nixpkgs.nixlore.dev>
References: <254013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254013#issuecomment-2941710607
X-GitHub-Login: nobodyinperson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried what this PR does, but it also results in the dreaded `No module named 'jupyterhub'` error. 😔

```nix
systemd.services.jupyterhub = {                                                                     
  preStart = ''                                                                                     
    ${config.services.jupyterhub.jupyterhubEnv}/bin/jupyterhub upgrade-db --config /nix/store/... # (or --db /var/lib/jupyterhub/jupyterhub.sqlite)
  '';                                                                                               
};                                                                                                  
```
