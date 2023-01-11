From: "brenix" <brenix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] helmfile: 0.145.2 -> 0.150.0
Date: Wed, 11 Jan 2023 19:01:08 +0000
Message-ID: <206734.rc1067357737@nixpkgs.nixlore.dev>
In-Reply-To: <206734.rc1067351597@nixpkgs.nixlore.dev>
References: <206734@nixpkgs.nixlore.dev> <206734.rc1067351597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206734#discussion_r1067357737
X-GitHub-Login: brenix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helmfile/default.nix b/pkgs/applications/networking/cluster/helmfile/default.nix
> @@ -22,9 +22,14 @@ buildGoModule rec {
>    nativeBuildInputs = [ installShellFiles ];
>  
>    postInstall = ''
> +    mkdir completions
> +    $out/bin/helmfile completion bash > completions/helmfile || true

Fixed, thanks for the suggestion!
