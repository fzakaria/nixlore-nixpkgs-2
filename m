From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor fixes for `emptyValue`s
Date: Thu, 17 Feb 2022 17:48:46 +0000
Message-ID: <160487.rc809314855@nixpkgs.nixlore.dev>
In-Reply-To: <160487.rc809311300@nixpkgs.nixlore.dev>
References: <160487@nixpkgs.nixlore.dev> <160487.rc809311300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160487#discussion_r809314855
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -402,7 +402,7 @@ rec {
>        let list = addCheck (types.listOf elemType) (l: l != []);
>        in list // {
>          description = "non-empty " + list.description;
> -        # Note: emptyValue is left as is, because another module may define an element.
> +        emptyValue = { };

Good idea, pushed this change
