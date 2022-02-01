From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bookstack: Make secret replacement strings more unique
Date: Tue, 01 Feb 2022 21:44:53 +0000
Message-ID: <157719.rc797055190@nixpkgs.nixlore.dev>
In-Reply-To: <157719.patch.be97b3b44d9e@nixpkgs.nixlore.dev>
References: <157719@nixpkgs.nixlore.dev> <157719.patch.be97b3b44d9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157719#discussion_r797055190
X-GitHub-Login: pennae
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

how about?
```suggestion
                else if isSecret v then "${placeholder v._secret}"
```
