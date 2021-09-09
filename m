From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 14:50:31 +0000
Message-ID: <137124.c916171844@nixpkgs.nixlore.dev>
In-Reply-To: <137124@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#issuecomment-916171844
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would expose the secrets to the nix store, which defeats the purpose of those tools in the first place. Even if we take the hash of encrypted secrets this is still not optimal as some people might prefer to even expose those to the nix store (in sops-nix its optional to add encrypted secrets to the nix store).

if you want to keep any and all secret information, including hashes of the encrypted secrets, out of the nix store, then yes. that won't work well. but if you're fine with having the hash of the encrypted secret in the store you can extract to, say, `/run/secrets/${some name)-${hash of encrypted secret}` instead of `/run/secrets/${some name}` regardless of where the encrypted secret actually lives and get automatic reload/restart for free. but eh, mostly just wondering whether there isn't a simpler way to get this kind of functionality :)
