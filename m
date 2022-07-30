From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Sat, 30 Jul 2022 02:59:18 +0000
Message-ID: <183396.c1200074391@nixpkgs.nixlore.dev>
In-Reply-To: <183396@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#issuecomment-1200074391
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... Honestly, the only other Go related thing I have in the flake is a custom `caddy` build, which shouldn't be affecting it... Either way, I've switched to using the following overlay:
```nix
final: prev: { gum = prev.gum or inputs.nixos-master.legacyPackages.${final.stdenv.targetPlatform.system}.gum; }
```
Thanks for trying, though!
