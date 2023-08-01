From: "dmoonfire" <dmoonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Tue, 01 Aug 2023 14:15:15 +0000
Message-ID: <246461.c1660421213@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1660421213
X-GitHub-Login: dmoonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a bunch of things, I edited `/var/lib/AdGuardHome/AdGuardHome.yaml`, deleted everything but the first few lines, and then did a redeploy. That got rid of a bunch of `blocked_services: []` entries that were in probably when I was manually editing(?) but weren't updated (maybe because the schema was set to 24 before it was copied up in the Nix closure?).

Edit: That ended up working, but not sure if there isn't something that can be done to help then next person who encounters this.
