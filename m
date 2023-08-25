From: "saserr" <saserr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] healthchecks: add DB, DB_NAME and support for several _FILE options
Date: Fri, 25 Aug 2023 09:24:18 +0000
Message-ID: <251323.rc1305420380@nixpkgs.nixlore.dev>
In-Reply-To: <251323.rc1305393343@nixpkgs.nixlore.dev>
References: <251323@nixpkgs.nixlore.dev> <251323.rc1305393343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251323#discussion_r1305420380
X-GitHub-Login: saserr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
> @@ -9,7 +9,7 @@ let
>    pkg = cfg.package;
>    boolToPython = b: if b then "True" else "False";
>  
> -  environment = { PYTHONPATH = pkg.pythonPath; } // cfg.settings;
> +  environment = { PYTHONPATH = pkg.pythonPath; } // (filterAttrs (_: value: value != null) cfg.settings);

Actually, I just checked and pyhton considers empty strings as `False` so 3rd options looks like a better option since it wouldn't require this filtering anymore. I'll update the CL.
