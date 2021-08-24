From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Tue, 24 Aug 2021 20:17:50 +0000
Message-ID: <135544.c904945272@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-904945272
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I must add that I tried stopping/starting the container with the problematic instance of nextcloud via systemctl [stop|start] container@SWcloud.service and I got an error related to the database connection (no route to host):

That's a bug in the nixos-container implementation, the networking uplink doesn't work until it's fully booted (i.e. `multi-user.target` is reached, because *after that* the host-side veth interface will be configured).

> If I try to restart the nextcloud-setup afterwards, I get the error reported in my first report (Exception: Updates between multiple major versions and downgrades are unsupported.): is it possible that the second error is connected to the route not found error?

Yes, perhaps some inconsistent state was somehow reached.

After skimming through the updater code: which `version` is in your `/var/lib/nextcloud/config/config.php`? Because that one has to be "compatible" with the hard-coded version from the source AFAIU.
