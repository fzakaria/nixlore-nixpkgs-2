From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/switch-to-configuration: Allow activation scripts to restart units
Date: Thu, 09 Sep 2021 05:47:58 +0000
Message-ID: <137124.c915782368@nixpkgs.nixlore.dev>
In-Reply-To: <137124@nixpkgs.nixlore.dev>
References: <137124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137124#issuecomment-915782368
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wouldn't those examples specifically be better served if they added some sort of hash to the path of the decrypted secret, which would propagate into units and cause restarts?

That would expose the secrets to the nix store, which defeats the purpose of those tools in the first place. Even if we take the hash of encrypted secrets this is still not optimal as some people might prefer to even expose those to the nix store (in sops-nix its optional to add encrypted secrets to the nix store).
