From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Thu, 23 Feb 2023 18:12:46 +0000
Message-ID: <215750.rc1116068637@nixpkgs.nixlore.dev>
In-Reply-To: <215750.patch.ebdfdae156da@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev> <215750.patch.ebdfdae156da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#discussion_r1116068637
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -291,6 +296,31 @@ in
> [...]
> +      wantedBy = [ "paperless-scheduler.service" ];
> +      before = [ "paperless-scheduler.service" ];
> +      after = [ "network-online.target" ];
> +      serviceConfig = defaultServiceConfig // {
> +        User = cfg.user;
> +        Type = "oneshot";
> +        # Enable internet access
> +        PrivateNetwork = false;

Restrict the downloader to only access the cache dir.
```suggestion
        PrivateNetwork = false;
        BindPaths = [];
```
