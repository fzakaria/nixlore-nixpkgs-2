From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 15:58:08 +0000
Message-ID: <124055.rc637566690@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467584@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637566690
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    mkdir -p $out
> +    ln -sf ${yarnDeps}/node_modules assets/node_modules
> +    mix deps.compile --path $out --no-deps-check

> I'm not sure you need to override the whole buildPhase here.

Tbh, I mostly redid the steps from the `Dockerfile` (and IIRC `mixRelease` didn't exist when I wrote a draft in Februrary). But yeah, I should've taken a closer look here, sorry! Will do next week.

But `buildPhase` (or `postBuild` - idk) is at least needed for the `npm` stuff.
