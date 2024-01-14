From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] nixos/systemd: don't require network-online.target for multi-user.target
Date: Sun, 14 Jan 2024 19:36:27 +0000
Message-ID: <258680.c1891050840@nixpkgs.nixlore.dev>
In-Reply-To: <258680@nixpkgs.nixlore.dev>
References: <258680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258680#issuecomment-1891050840
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Is it planned to make `multi-user.target` depend on `network.target` instead?
> > 
> > 
> > I don't think any other distributions do this.
> 
> I think otherwise services like NetworkManager might not get pulled up correctly on boot.

I believe this is incorrect. On my arch system the following is the case:

systemd-networkd is wants=network.target, wantedby=multi-user.target; network.target is after=systemd-networkd.service. 

Thus we don't need any wacky stuff above and beyond upstream.
