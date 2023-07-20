From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Thu, 20 Jul 2023 19:16:10 +0000
Message-ID: <244477.c1644464294@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1644464294
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what this solves for? The `environmentFile` is just that, and can be generated in your nix configs through pkgs.writeText if you plan to put environment variables in your configuration (not recommended), or can point to a file somewhere else on the file system for other use cases. Adding an option which explicitly enables a bad practice (AKA credentials in your nix store/configs if not using this _FILE prefix) seems like a bad idea to add, and for other use cases It's not clear what we gain over environmentFile.
