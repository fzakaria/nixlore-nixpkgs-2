From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 27 Apr 2024 17:06:06 +0000
Message-ID: <260006.c2081097551@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-2081097551
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, for the feature of `ENV_` for secrets in `environmentFile` I think it is great idea to add those sercets without hardcode them in nix store.
However I cannot get it insert into `/etc/prosody/prosody.cfg` (it becomes literally `turn_external_secret = ENV_TURN_EXTERNAL_SECRET`), and turned out my TURN relay is misconfigured but I did not noticed it because somehow XMPP calls still works.
I tested import the environment file as a normal file and also tested combined the `environmentFile` option with `sops-nix`, neither of it seems to work.
Now I just hardcoded it in nix store as a work around, but not ideal.
