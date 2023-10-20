From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A function `rebuildDependencyClosure` that produces an efficient closure for offline rebuilds
Date: Fri, 20 Oct 2023 07:47:16 +0000
Message-ID: <180529.c1772248566@nixpkgs.nixlore.dev>
In-Reply-To: <180529@nixpkgs.nixlore.dev>
References: <180529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180529#issuecomment-1772248566
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baloo I'm not sure either.

Maybe [`exportReferencesGraph`](https://nixos.org/manual/nix/stable/language/advanced-attributes#adv-attr-exportReferencesGraph) on the `.drvPath`, though https://github.com/NixOS/nix/issues/9146 could be a problem. Not sure if the outputs are included in the first place, and recovering string contexts for them [isn't allowed](https://github.com/NixOS/nix/issues/5868) in pure mode at this time (if we need to?).

[`builtins.outputOf`](https://nixos.org/manual/nix/unstable/language/builtins.html?highlight=outputOf#builtins-outputOf) is still experimental, though that doesn't list the outputs.

Maybe `import` the `.drv` file? Not something you would normally do. I think it's really old functionality from the time the expression language was new, but it _might_ do the job.
