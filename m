From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/update-users-groups: read access to /etc/shadow for group shadow
Date: Wed, 17 Mar 2021 19:15:26 +0000
Message-ID: <116644.c801343421@nixpkgs.nixlore.dev>
In-Reply-To: <116644@nixpkgs.nixlore.dev>
References: <116644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116644#issuecomment-801343421
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd modify the nginx service and add `systemd.services.nginx.serviceConfig.SupplementaryGroups = [ "shadow" ];` -- that's how I do it for services that need my `keys` group.

---

FWIW, my Pihole installation has `/etc/shadow` as `0640` as well. (A fresh Arch ISO has `0400`, but the file is owned by `root:root`.)

I don't think it really matters, since it's owned by root... root can do whatever it wants with that file even if it's r/o.
