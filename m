From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Thu, 11 May 2023 14:13:22 +0000
Message-ID: <230821.rc1191235677@nixpkgs.nixlore.dev>
In-Reply-To: <230821.rc1189751816@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev> <230821.rc1189751816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#discussion_r1191235677
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/pyca/default.nix b/pkgs/applications/video/pyca/default.nix
> @@ -1,25 +1,70 @@
> [...]
>      flask
> +    prometheus-client
>    ];
>  
> +  postPatch = ''
> +    sed -i -e 's#static_folder=.*#static_folder="${frontend}/static")#' pyca/ui/__init__.py
> +  '';
> +

Didn't even know about that. Fixed!
