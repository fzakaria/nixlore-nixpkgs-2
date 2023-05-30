From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maddy: 0.6.3 -> 0.7.0
Date: Tue, 30 May 2023 09:32:28 +0000
Message-ID: <234930.rc1210006124@nixpkgs.nixlore.dev>
In-Reply-To: <234930.rc1209995752@nixpkgs.nixlore.dev>
References: <234930@nixpkgs.nixlore.dev> <234930.rc1209995752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234930#discussion_r1210006124
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -335,12 +335,13 @@ in {
>        };
>  
>        secrets = lib.mkOption {
> -        type = lib.types.path;
> +        type = with types; listOf path;

This feels too complicated, or we only support listing a single file as it was?
