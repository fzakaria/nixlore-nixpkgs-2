From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: ensure upload directory exists
Date: Wed, 18 May 2022 18:11:09 +0000
Message-ID: <173249.rc876199314@nixpkgs.nixlore.dev>
In-Reply-To: <173249.patch.0a5d00612458@nixpkgs.nixlore.dev>
References: <173249@nixpkgs.nixlore.dev> <173249.patch.0a5d00612458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173249#discussion_r876199314
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1020,6 +1020,7 @@ in
>          ${pkgs.envsubst}/bin/envsubst \
>            -o ${cfg.workDir}/config.json \
>            -i ${prettyJSON cfg.configuration}
> +        mkdir -p ${cfg.configuration.uploadsPath}

I think a tmpfiles rule would be a better fit here
