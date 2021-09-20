From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Mon, 20 Sep 2021 18:43:22 +0000
Message-ID: <131118.c923183745@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-923183745
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I've been putting some thought into this, and yeah, you're right, this is a problem and I think we should solve it, especially before the next release.

I see two ways, as you mention, we would need to apply permissions to the parent dataset. This is not something we could determine in nix, it has to be in runtime. Especially since it will change from first to second run.

The other way would be to document this within the `configuration.nix` file, but I'd rather solve it in the unit to be done automatically.
