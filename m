From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renew fails if there is a local DNS server configured as the system resolver
Date: Tue, 22 Dec 2020 16:43:57 +0000
Message-ID: <106862.c749647796@nixpkgs.nixlore.dev>
In-Reply-To: <106862@nixpkgs.nixlore.dev>
References: <106862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-749647796
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A quick but hacky solution to this to whoever may arrive here is to simply add a dependency on your DNS server to `acme-fixperms.service` like so:
> 
> ```nix
> systemd.services."acme-fixperms".wants = [ "bind.service" ];
> systemd.services."acme-fixperms".after = [ "bind.service" ];
> ```
> 
> This works because all cert renewals already depend on `acme-fixperms.service`

I don't believe a fix like that can actually work, since when you do `systemctl restart acme-fqdn.service unbound.service` AFAIK no dependency resolution happens.

(Which basically repeats what Arian said in https://github.com/NixOS/nixpkgs/issues/106862#issuecomment-744274632)
