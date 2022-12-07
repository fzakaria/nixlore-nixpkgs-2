From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installer doesn't update nixpkgs flake input correctly
Date: Wed, 07 Dec 2022 14:46:43 +0000
Message-ID: <204292.c1341073815@nixpkgs.nixlore.dev>
In-Reply-To: <204292@nixpkgs.nixlore.dev>
References: <204292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204292#issuecomment-1341073815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I vote for removing the flake registry

That wouldn't work and we must keep some variant of it because otherwise ``nix shell nixpkgs#hello`` breaks and typing github:nixos/nixpkgs everytime instead is even more inconvenient. Ideally I would want to type ``nix shell hello``.

> Its interface is far less intuitive and discoverable compared to nix-channel.

I strongly disagree with this. I have seen many people that struggle with managing channels and especially the root fallback channel and often forgetting that it exists and needs to be updated.

---

The underlying issue here is that the flake template defaults to nixpkgs and not nixos-unstable or nixos-stable. Also the template fails to explain that with a comment. Generally the template is very bare and almost the bare minimum you need to work and it should be improved a lot.
Completely removing the flake registry would definitely be the wrong decision here.
