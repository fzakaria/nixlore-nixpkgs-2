From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Wed, 10 Feb 2021 23:09:11 +0000
Message-ID: <106901.rc574147222@nixpkgs.nixlore.dev>
In-Reply-To: <106901.rc573356402@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.rc573356402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r574147222
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
> @@ -0,0 +1,46 @@
> [...]
> +  initialMakeWrapperArgs = [
> +      "${helm}/bin/helm" "${placeholder "out"}/bin/helm"
> +      "--argv0" "$0"
> +      "--set" "HELM_PLUGINS" "${pluginsDir}"
> +    ];
> +    pluginsDir = concatStringsSep ":" plugins;
> +  in
> +  symlinkJoin {

because paths copies everything (manpage etc), but makeWrapper requires no preexising `$out/bin/helm` hence the `rm` call
