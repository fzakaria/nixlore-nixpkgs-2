From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes immediately after startup
Date: Thu, 25 Jun 2020 07:20:13 +0000
Message-ID: <91349.c649299931@nixpkgs.nixlore.dev>
In-Reply-To: <91349@nixpkgs.nixlore.dev>
References: <91349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91349#issuecomment-649299931
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found out what's causing these crashes. My machine has a couple of auto-mounted NFS shares configured in `/etc/fstab`, e.g.: 

    foo.example.org:/bar /bar nfs4 noauto,ro,x-systemd.automount,x-systemd.idle-timeout=5min,_netdev 0 0

Now, the servers that provide those mount points are reachable only after I've started a VPN. When I run `steam` with that VPN up, it works fine. If I run `steam` with the VPN down, it crashes.
