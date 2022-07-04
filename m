From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit ignore deepClone and does a shallow clone anyway
Date: Mon, 04 Jul 2022 09:05:01 +0000
Message-ID: <179788.c1173554889@nixpkgs.nixlore.dev>
In-Reply-To: <179788@nixpkgs.nixlore.dev>
References: <179788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179788#issuecomment-1173554889
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the point of using `deepClone` is to retain the full git history, my use case is merging multiple repos into one, while preserving history, which is why I needed deepClone to work (though I could work around it by not doing this in a nix derivation). It's here :
https://github.com/input-output-hk/cardano-world/blob/prepare-monorepo/nix/cardano/prepare-mono-repo/default.nix

#130040 force use of `--depth=1` (shallow clone), even if a `deepClone` is asked for.
