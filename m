From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Sun, 16 May 2021 01:04:18 +0000
Message-ID: <122374.c841747796@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841747796
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson Always a pleasure to have a contribution!

to give a bit of context, the deps.nix file is automatically generated, but it can be edited manually of course. We have had a similar discussion regarding prod and dev deps. Basically, mix2nix will generate a deps.nix with all the dev dependencies. For production then there are several choices. 
- You make another deps.prod.nix manually and use that
- You just use the same deps.nix provided dev dependencies include prod dependencies.
I think any kind of custom env configuration should be the same. Include all the dependencies in the deps.nix or if you have really distinct use cases, make manually separate dependencies file.
Depending on how frequent this is, we can add features to mix2nix to make this easier.

Let me know if I haven't answered your concern.
