From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns support for nss does not work when networkd is enabled
Date: Wed, 16 Jun 2021 22:54:10 +0000
Message-ID: <98050.c862782866@nixpkgs.nixlore.dev>
In-Reply-To: <98050@nixpkgs.nixlore.dev>
References: <98050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98050#issuecomment-862782866
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wucke13 You can use systemd-resolved's mDNS resolver instead of Avahi. Remove all the Avahi related config and add `systemd.network.networks.<name>.networkConfig.MulticastDNS = true` (or `"resolve"` if you want to only resolve and not advertise).
