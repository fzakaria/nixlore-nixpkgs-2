From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Fri, 22 Oct 2021 11:44:58 +0000
Message-ID: <141477.rc734468415@nixpkgs.nixlore.dev>
In-Reply-To: <141477.rc734447124@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.rc734447124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r734468415
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -9,27 +12,56 @@
> [...]
> +    configurePhase = ''
> +      ln -s ${codemirrorNode.nodeDependencies}/lib/node_modules node_modules
> +    '';
> +    buildPhase = ''
> +      PUBLIC_URL=. npm run build
> +    '';
> +    installPhase = "mkdir -p $out && mv lib dist $out";
> +    distPhase = "true";

Sometimes I really don't understand the intent of these kinds of reviews, especially `:` vs `true` oO
