From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bookstack: Make secret replacement strings more unique
Date: Wed, 02 Feb 2022 11:27:04 +0000
Message-ID: <157719.rc797510531@nixpkgs.nixlore.dev>
In-Reply-To: <157719.rc797055190@nixpkgs.nixlore.dev>
References: <157719@nixpkgs.nixlore.dev> <157719.rc797055190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157719#discussion_r797510531
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -385,13 +385,13 @@ in {
>                  else if isString v then v
>                  else if true  == v then "true"
>                  else if false == v then "false"
> -                else if isSecret v then v._secret
> +                else if isSecret v then "@_@${v._secret}@_@"

Yeah, I was actually thinking of using `hashString`, which seems to work well, so I'll switch to that instead.
