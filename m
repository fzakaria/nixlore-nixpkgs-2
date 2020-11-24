From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Tue, 24 Nov 2020 08:57:31 +0000
Message-ID: <99016.rc529305982@nixpkgs.nixlore.dev>
In-Reply-To: <99016.rc529100481@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.rc529100481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r529305982
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      pushd frontend
> +      ln -s ${nodeDependencies}/lib/node_modules ./node_modules
> +      export PATH="${nodeDependencies}/bin:$PATH"
> +      NODE_ENV=production npm run build

No, this is only required for the build of the static files.
