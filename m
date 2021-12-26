From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sun, 26 Dec 2021 20:36:09 +0000
Message-ID: <150285.c1001239204@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-1001239204
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is possible to log in to Microsoft accounts, [this has been documented on the Wiki](https://nixos.wiki/wiki/MultiMC). For that reason, there is no need for `multimc-bin`, see [this comment](https://github.com/NixOS/nixpkgs/issues/143022#issuecomment-952094281).

My bad, I did not realize sooner that this was possible. I just put my msaClientID and it's working fine, thanks!

I believe it's important to let the final user choice if they prefer to use a binary with upstream msaClientID (which would be non-free?) or if they rather prefer to supply their own msaClientID with the fully-opensource variant.

> Maybe creating multimc-bin and DevLauncher (we could also brand the latter ourselfes to give it a better name) could coexist as a package and multimc could fail to evaluate with an explanation and a reference to both?

I mostly agree with what @thelegy proposed, but to simplify the transition I would keep the name `multimc` (rather than `multimc-bin`) for the binary distribution and mark this package as non-free (to warn users). 

> Also a nice addition could be to detect on startup, that there is no config for the variant of the launcher, but for the other one, so the config could be copied over the ease the migration.

Maybe we could patch the opensource variant so that it uses the same configuration as multimc to keep things simple for users.
