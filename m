From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 21 Jan 2022 16:53:20 +0000
Message-ID: <151082.c1018684894@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-1018684894
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also very non-trivial/near impossible to work around as `if then else` doesn't play well with the module system and an ugly `mkMerge` of `mkIf`s still fails because `virtualisation.vmVariant` (guarded behind a false `mkIf` statement!) doesn't exist in older Nixpkgs and the module system still complains.   

I finally found a workaround (`_module.check = false;` and `virtualisation.vmVariant = lib.mkIf ...`) but that took quite a while to debug.
