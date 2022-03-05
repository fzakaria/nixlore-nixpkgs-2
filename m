From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Sat, 05 Mar 2022 12:22:50 +0000
Message-ID: <162686.c1059754043@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-1059754043
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use the `ResolvConf=` setting from `systemd.nspawn(5)`. With that you can either forward the host's resolv.conf or not. The container-side uses networkd so you can configure your own networkd/resolved setup within the container as well.

The whole point of the change is to support as much of the usptream features as possible.

Btw, I know that the PR requires a bit of work, I'll be on vacation now, after that I'll hope that I'll get to work on that :)
