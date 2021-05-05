From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Wed, 05 May 2021 18:35:29 +0000
Message-ID: <121758.rc626806606@nixpkgs.nixlore.dev>
In-Reply-To: <121758.rc626212517@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev> <121758.rc626212517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#discussion_r626806606
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/ssm-agent/default.nix b/pkgs/applications/networking/cluster/ssm-agent/default.nix
> @@ -96,8 +99,14 @@ buildGoPackage rec {
>      popd
>    '';
>  
> +  postInstall = ''
> +    mkdir -p $out/etc
> +    cp ${src}/amazon-ssm-agent.json.template $out/etc/.
> +    cp ${src}/seelog_unix.xml $out/seelog.xml.template

Ah, right. I forgot about that.
