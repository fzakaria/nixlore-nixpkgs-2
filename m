From: "collinarnett" <collinarnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS does not work with Raspberri Pi as k3s agent
Date: Mon, 06 Jun 2022 18:30:25 +0000
Message-ID: <175513.c1147755254@nixpkgs.nixlore.dev>
In-Reply-To: <175513@nixpkgs.nixlore.dev>
References: <175513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175513#issuecomment-1147755254
X-GitHub-Login: collinarnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured it out after many ablations that what I was missing was opening these ports on both machines.
```nix
networking.firewall.allowedTCPPorts = [ 6443 ];
networking.firewall.allowedUDPPorts = [ 8472 ];
```
I didn't need any other additions to my configs.
