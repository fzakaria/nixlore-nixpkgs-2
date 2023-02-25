From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Move to lib.getExe
Date: Sat, 25 Feb 2023 16:34:02 +0000
Message-ID: <218269.rc1117946576@nixpkgs.nixlore.dev>
In-Reply-To: <218269.patch.98dd7f530754@nixpkgs.nixlore.dev>
References: <218269@nixpkgs.nixlore.dev> <218269.patch.98dd7f530754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218269#discussion_r1117946576
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -512,7 +512,7 @@ in
>              cp -f ${configFile} ${runConfig}
>  
>              if [ ! -s ${secretKey} ]; then
> -                ${gitea}/bin/gitea generate secret SECRET_KEY > ${secretKey}
> +                ${lib.getExe gitea} generate secret SECRET_KEY > ${secretKey}

this is used in so many places that it definitely deserves its own binding beside `gitea`
