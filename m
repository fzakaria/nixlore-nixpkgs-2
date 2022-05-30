From: "clerie" <clerie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: make more secrets persistent
Date: Mon, 30 May 2022 19:57:01 +0000
Message-ID: <108676.rc885056034@nixpkgs.nixlore.dev>
In-Reply-To: <108676.rc874742666@nixpkgs.nixlore.dev>
References: <108676@nixpkgs.nixlore.dev> <108676.rc874742666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108676#discussion_r885056034
X-GitHub-Login: clerie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -349,7 +349,7 @@ in
>          {
>            DOMAIN = cfg.domain;
>            STATIC_ROOT_PATH = cfg.staticRootPath;
> -          LFS_JWT_SECRET = "#jwtsecret#";
> +          LFS_JWT_SECRET = "#lfsjwtsecret#";

Actually not. Have a look at the `preStart` in the systemd unit (line 470).
For each secret there is a dedicated file. If the file does not exist, a new secret will be generated and saved in this file. Afterwards every "magic string" will be replaced with the value saved in that file.

So as long as you don't mess around with these files you should be fine.
