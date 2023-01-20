From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Fri, 20 Jan 2023 09:55:33 +0000
Message-ID: <140774.c1398155235@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1398155235
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On linux this works because dead code elimination takes care of pruning unused constants in `Paths_`

On macOS it's most likely because of not enough DCE, I've only found https://gitlab.haskell.org/ghc/ghc/-/issues/11040 in ghc about this.

cc @angerman @bgamari for help
