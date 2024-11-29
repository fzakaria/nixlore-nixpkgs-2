From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 29 Nov 2024 22:07:35 +0000
Message-ID: <122608.rc1863959422@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1846077556@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1846077556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1863959422
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/make-layers.nix b/pkgs/build-support/docker/make-layers.nix
> @@ -0,0 +1,47 @@
> [...]
> +    __structuredAttrs = true;
> +    # graph, exclude_paths and pipeline are expected by the
> +    # flatten_references_graph executable.
> +    exportReferencesGraph.graph = closureRoots;
> +    exclude_paths = excludePaths;
> +    inherit pipeline;
> +    # builder cannot refer to derivation outputs
> +    PATH = "${coreutils}/bin:${flattenReferencesGraph}/bin:${jq}/bin";

done in 266283bec3ae
