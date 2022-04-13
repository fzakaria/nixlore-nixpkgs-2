From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 02:14:52 +0000
Message-ID: <161788.c1097480485@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097480485
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Although I did make the module run nix-collect-garbage -d to delete generation 1, so I'm not sure why it's still showing up. Generation 2 should be your only option. Does anyone know some way to hard reset the generation counter?

It won't reset the counter, but will remove generation 1 hopefully: `nix-env -p /nix/var/nix/profiles/system --delete-generation 1`. Manual implies you'll need to GC *afterwards*:

> Periodically deleting old generations is important to make garbage collection effective.
