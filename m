From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: better defaults for hardware acceleration
Date: Tue, 31 May 2022 07:04:49 +0000
Message-ID: <175439.c1141743638@nixpkgs.nixlore.dev>
In-Reply-To: <175439@nixpkgs.nixlore.dev>
References: <175439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175439#issuecomment-1141743638
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested this yet, but in principle I'm all for it. One thing to note is from the `systemd.resource-control(5)` man page, under the `DeviceAllow=` section:

> The device group is matched according to filename globbing rules, you may hence use the "*" and "?"  wildcards. (Note that such globbing wildcards are not available for device node path specifications!)

From what I understand, this would mean that `DeviceAllow = [ "/dev/dri/*" ];` isn't understood by systemd? We might need to put `DeviceAllow = [ "char-drm rw" ];` instead.
