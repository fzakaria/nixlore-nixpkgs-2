From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: provide a better error message when "imports" contains a list
Date: Tue, 04 May 2021 03:48:26 +0000
Message-ID: <114955.rc625493076@nixpkgs.nixlore.dev>
In-Reply-To: <114955.rc625474401@nixpkgs.nixlore.dev>
References: <114955@nixpkgs.nixlore.dev> <114955.rc625474401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114955#discussion_r625493076
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -223,7 +223,12 @@ rec {
>            };
>          in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
>            let
> -            module = loadModule args parentFile "${parentKey}:anon-${toString n}" x;
> +            defs = [{ file = parentFile; value = x; }];
> +            module =
> +              if builtins.isList x then

Fixed
