From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Fri, 10 Sep 2021 07:32:12 +0000
Message-ID: <137124.c916695780@nixpkgs.nixlore.dev>
In-Reply-To: <137124@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#issuecomment-916695780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That would expose the secrets to the nix store, which defeats the purpose of those tools in the first place. Even if we take the hash of encrypted secrets this is still not optimal as some people might prefer to even expose those to the nix store (in sops-nix its optional to add encrypted secrets to the nix store).
> 
> if you want to keep any and all secret information, including hashes of the encrypted secrets, out of the nix store, then yes. that won't work well. but if you're fine with having the hash of the encrypted secret in the store you can extract to, say, `/run/secrets/${some name)-${hash of encrypted secret}` instead of `/run/secrets/${some name}` regardless of where the encrypted secret actually lives and get automatic reload/restart for free. but eh, mostly just wondering whether there isn't a simpler way to get this kind of functionality :)

There are also tools like hashicorp's vault, where secrets are not stored along with the source code, but provided at runtime and they can also rotate independent of the nix code - In which case the hashing part would not work as well.
