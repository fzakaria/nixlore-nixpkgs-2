From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpd: switch to DynamicUser
Date: Wed, 29 Sep 2021 13:49:13 +0000
Message-ID: <139873.c930194518@nixpkgs.nixlore.dev>
In-Reply-To: <139873@nixpkgs.nixlore.dev>
References: <139873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139873#issuecomment-930194518
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference I noticed between running as root and unprivilged is that the daemon expects the `dhpd.leases` file to exists: it doesn't create it. My theory is that the running dhpd process thinks to be the unprivilged child of the initial dhpd process running as root (which in this case doesn't exist) and is probably responsible for some sort of initial setup.
So, before merging I should check this more carefully: it's possible more tasks needs to be performed in the preStart script.
