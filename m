From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In some cases, enabling networkd will break in-initrd network
Date: Wed, 12 Jun 2024 16:59:46 +0000
Message-ID: <157034.c2163512812@nixpkgs.nixlore.dev>
In-Reply-To: <157034@nixpkgs.nixlore.dev>
References: <157034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157034#issuecomment-2163512812
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But, at least it's easier with systemd initrd, since you can just do `boot.initrd.systemd.network = config.systemd.network;`
> 
> Why isn't this the default?

Because networkd in initrd came later than networkd elsewhere, and doing do might have had the chance to break peoples' setups. We should go the deprecation warning approach, once all usecases are confirmed to work, or at least explored.
