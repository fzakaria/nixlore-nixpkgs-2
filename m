From: "vereis" <vereis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prowlarr service: allow setting user and group
Date: Thu, 15 Jun 2023 09:31:22 +0000
Message-ID: <236428.rc1230730074@nixpkgs.nixlore.dev>
In-Reply-To: <236428.rc1229490851@nixpkgs.nixlore.dev>
References: <236428@nixpkgs.nixlore.dev> <236428.rc1229490851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236428#discussion_r1230730074
X-GitHub-Login: vereis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -27,13 +39,22 @@ in
>  
>        serviceConfig = {
>          Type = "simple";
> -        DynamicUser = true;
> +        User = cfg.user;
> +        Group = cfg.group;
>          StateDirectory = "prowlarr";
>          ExecStart = "${pkgs.prowlarr}/bin/Prowlarr -nobrowser -data=/var/lib/prowlarr";

Oh I was unaware of this. I'll try to set that and see if it helps!

@jian-lin @mweinelt thank you for your reviews, I'll reproduce the original problem I had (it seems to only happen after a few days...) and try the suggested fix, as well as post the error here.

Thanks again :heart:
