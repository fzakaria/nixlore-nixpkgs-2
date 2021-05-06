From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: make toDerivation x always work when isStorePath x
Date: Thu, 06 May 2021 23:00:36 +0000
Message-ID: <119406.rc627817587@nixpkgs.nixlore.dev>
In-Reply-To: <119406@nixpkgs.nixlore.dev>
References: <119406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119406#discussion_r627817587
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -325,7 +325,7 @@ rec {
>    /* Converts a store path to a fake derivation. */
>    toDerivation = path:
>      let
> -      path' = builtins.storePath path;
> +      path' = builtins.storePath (toString path);

Is this still needed though? I wouldn't think so
