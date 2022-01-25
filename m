From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] lib.modules: Let module declare options directly in bare submodule
Date: Tue, 25 Jan 2022 13:21:29 +0000
Message-ID: <156533.rc791703318@nixpkgs.nixlore.dev>
In-Reply-To: <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
References: <156533@nixpkgs.nixlore.dev> <156533.patch.c4b38702e59e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156533#discussion_r791703318
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -471,6 +471,18 @@ rec {
>            [{ inherit (module) file; inherit value; }]
>          ) configs;
>  
> +      # Convert an option tree decl to a submodule option decl
> +      optionTreeToOption = decl:
> +        if builtins.trace decl isOption decl.options

Don't forget to remove the trace
