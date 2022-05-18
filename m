From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: ensure upload directory exists
Date: Wed, 18 May 2022 18:41:19 +0000
Message-ID: <173249.rc876230266@nixpkgs.nixlore.dev>
In-Reply-To: <173249.rc876199314@nixpkgs.nixlore.dev>
References: <173249@nixpkgs.nixlore.dev> <173249.rc876199314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173249#discussion_r876230266
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1020,6 +1020,7 @@ in
>          ${pkgs.envsubst}/bin/envsubst \
>            -o ${cfg.workDir}/config.json \
>            -i ${prettyJSON cfg.configuration}
> +        mkdir -p ${cfg.configuration.uploadsPath}

It is not a temp file, it is the target of uploaded files from the web frontend. Maybe if you use s3 or something, but on a default configuration, this is where your data resides.
