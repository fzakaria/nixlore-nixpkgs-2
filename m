From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helmPlugins.helm-s3: 0.10.0 -> 0.14.0
Date: Fri, 07 Jul 2023 16:11:25 +0000
Message-ID: <239838.rc1256076548@nixpkgs.nixlore.dev>
In-Reply-To: <239838.rc1254984121@nixpkgs.nixlore.dev>
References: <239838@nixpkgs.nixlore.dev> <239838.rc1254984121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239838#discussion_r1256076548
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-s3.nix
> @@ -2,25 +2,25 @@
> [...]
>    postPatch = ''
>      sed -i '/^hooks:/,+2 d' plugin.yaml
>    '';
>  
> -  checkPhase = ''
> -    make test-unit
> -  '';
> +  ldflags = [ "-s" "-w" "-X main.version=${version}" ];

Thanks, I'll take a quick pass at it.
