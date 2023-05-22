From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] helmfile: set HELM_PLUGINS if pluginsDir is given
Date: Mon, 22 May 2023 16:57:25 +0000
Message-ID: <231312.rc1200780721@nixpkgs.nixlore.dev>
In-Reply-To: <231312.rc1195795721@nixpkgs.nixlore.dev>
References: <231312@nixpkgs.nixlore.dev> <231312.rc1195795721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231312#discussion_r1200780721
X-GitHub-Login: yurrriq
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

Yep... I meant `lib.optionals`. Thanks.
