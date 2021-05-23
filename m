From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Sun, 23 May 2021 15:56:57 +0000
Message-ID: <124055.rc637566577@nixpkgs.nixlore.dev>
In-Reply-To: <124055.rc637467257@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev> <124055.rc637467257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#discussion_r637566577
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/plausible/default.nix b/pkgs/servers/web-apps/plausible/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    runHook preBuild
> +
> +    mkdir -p $out
> +    ln -sf ${yarnDeps}/node_modules assets/node_modules
> +    mix deps.compile --path $out --no-deps-check
> +    mix compile --no-deps-check --path $out
> +
> +    npm run deploy --prefix ./assets

Yeah, should've added a comment in the first place, sorry!
The thing is, when I run `mix phx.digest`, it was complaining about missing dependencies and I didn't really understand why. Do you have an idea or want to take a look? Otherwise I can do it next week (IIRC this is used for minify tasks and such, I tested plausible a bit and it seemed to run OK for me, so maybe there's no actual need anyways).
