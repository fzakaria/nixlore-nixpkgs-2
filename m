From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: Respect nixpkgs Python package overrides instead of replacing them
Date: Wed, 16 Jun 2021 07:46:52 +0000
Message-ID: <104161.rc652435808@nixpkgs.nixlore.dev>
In-Reply-To: <104161.patch.59b0d4db9c86@nixpkgs.nixlore.dev>
References: <104161@nixpkgs.nixlore.dev> <104161.patch.59b0d4db9c86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104161#discussion_r652435808
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -45,10 +45,14 @@ let
> [...]
>  
> -  py = python3.override {
> -    # Put packageOverrides at the start so they are applied after defaultOverrides
> -    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([ packageOverrides ] ++ defaultOverrides);
> -  };
> +  py = python3.override(oa: {
> +    # Put packageOverrides at the start so they are applied after
> +    # defaultOverrides and upstream overrides

Maybe
```suggestion
    # defaultOverrides and overlay overrides
```
is a better wording?
