From: "Staberinde" <Staberinde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmfile: set HELM_PLUGINS if pluginsDir is given
Date: Wed, 17 May 2023 00:04:22 +0000
Message-ID: <231312.rc1195795721@nixpkgs.nixlore.dev>
In-Reply-To: <231312.patch.ec669e654776@nixpkgs.nixlore.dev>
References: <231312@nixpkgs.nixlore.dev> <231312.patch.ec669e654776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231312#discussion_r1195795721
X-GitHub-Login: Staberinde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
> @@ -19,9 +25,14 @@ buildGoModule rec {
>  
>    ldflags = [ "-s" "-w" "-X go.szostok.io/version.version=v${version}" ];
>  
> -  nativeBuildInputs = [ installShellFiles ];
> +  nativeBuildInputs =
> +    [ installShellFiles ] ++
> +    lib.optionalString (pluginsDir != null) [ makeWrapper ];

I don't think `optionalString` will work here, you might need to use the full `if ... then ... else` syntax
