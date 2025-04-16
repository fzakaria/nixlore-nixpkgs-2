From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: ignore global and user git config
Date: Wed, 16 Apr 2025 17:51:57 +0000
Message-ID: <256628.c2810294111@nixpkgs.nixlore.dev>
In-Reply-To: <256628@nixpkgs.nixlore.dev>
References: <256628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256628#issuecomment-2810294111
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `GIT_CONFIG_NOSYSTEM=1` makes particular sense for unsandboxed usage, but it also breaks systems that are relying on `/etc/gitconfig` to provide access to private or enterprise repositories. As it happens, we rely on it for that purpose and we even mount a stripped down version into the sandbox via `/etc/gitconfig=/special/sandboxed/gitconfig`. To get around this setting, I've been setting `GIT_CONFIG_GLOBAL=/etc/gitconfig` when using `nix-prefetch-git` unsandboxed and even setting it in `netrcPhase` so that `fetchgit` will use our config.

For unsandboxed usage, I don't see an obvious improvement to what we have. But for sandboxed builds, I think we could leave `GIT_CONFIG_NOSYSTEM=0` because the sandbox should prevent any "funny business." If people *mount* `/etc/gitconfig` into the sandbox, then they apparently *want* that "funny business" to work. Should we try to detect that we're in a sandbox and choose this setting based on that? Or simply change this value in `fetchgit` itself? I suppose `__noChroot` users could be affected, but I'm not sure how much we care about making their lives less bad--they expect things to be funny.
