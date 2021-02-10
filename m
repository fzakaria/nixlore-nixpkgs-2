From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes-helm: support plugins
Date: Wed, 10 Feb 2021 00:37:53 +0000
Message-ID: <106901.rc573356402@nixpkgs.nixlore.dev>
In-Reply-To: <106901.patch.044be52bc28f@nixpkgs.nixlore.dev>
References: <106901@nixpkgs.nixlore.dev> <106901.patch.044be52bc28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106901#discussion_r573356402
X-GitHub-Login: yurrriq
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

why `symlinkJoin` with a singleton `paths` and then `rm $out/bin/helm`?
