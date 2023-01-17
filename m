From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs/development/node-packages/generate.sh fails because of quicktype
Date: Tue, 17 Jan 2023 19:52:06 +0000
Message-ID: <211268.c1385966414@nixpkgs.nixlore.dev>
In-Reply-To: <211268@nixpkgs.nixlore.dev>
References: <211268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211268#issuecomment-1385966414
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I was able to track it down to this change (18.0.6 -> 19.0.4)
https://github.com/quicktype/quicktype/compare/f347c71e607451804894fe26e04dcdc152ac47a0..20296629979c6c4d783f1b02075da80eb00ba166

In particular I guess this is problematic (at least with node2nix)
https://github.com/quicktype/quicktype/blob/20296629979c6c4d783f1b02075da80eb00ba166/packages/quicktype-graphql-input/package.json#L15

Easiest fix would be to pin `quicktype` to `18.0.6` until the problem is resolved. Opinions?
