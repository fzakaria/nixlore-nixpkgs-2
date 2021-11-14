From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between nbclient and jupyter_client
Date: Sun, 14 Nov 2021 18:37:17 +0000
Message-ID: <145968.c968342325@nixpkgs.nixlore.dev>
In-Reply-To: <145968@nixpkgs.nixlore.dev>
References: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968#issuecomment-968342325
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the report with the thorough explanations.

This seems to be an issue with [home-manager](https://github.com/nix-community/home-manager). For some reason they don't set `ignoreCollisions = true` in their `buildEnv` call in `modules/home-environment.nix`.

For the actual collision I'm afraid we can't do much about it. Users of both `jupyter-client` and `nbclient` might expect to find `jupyter-run` in the closure.

So I'd suggest to ask home-manager to allow collisions, or move your colliding packages into `environment.systemPackages`.

Feel free to ping me if you think there is another cause for the issue.
