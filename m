From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Xserver exclude packages
Date: Tue, 12 Apr 2022 19:32:46 +0000
Message-ID: <168194.rc848801177@nixpkgs.nixlore.dev>
In-Reply-To: <168194.rc847303696@nixpkgs.nixlore.dev>
References: <168194@nixpkgs.nixlore.dev> <168194.rc847303696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168194#discussion_r848801177
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -194,6 +194,21 @@ rec {
>        (( ! $inherit_errexit_enabled )) && shopt -u inherit_errexit
>      '';
>  
> +  /* Remove packages of packagesToRemove from packages, based on their names

wouldn't it make more sense to just specify a list of names instead of a list which gets implicitly mapped to gather the names to remove, and make the mapping, if any happens, explicit in the end user code? and maybe add some transition code which can handle both cases and use it in the gnome case...?

*edit* ok, it seems as if this was already used widely. I'm somewhat against it as a concept, for the same reasons as jtojnar. imo the name does not fit perfectly, because it doesn't take a list of strings, but a list of derivations, even tho it only uses the names... that should be made explicit in the "function name". Or split it into two functions, one which just takes a list of names, and another one which adds the terrible obscure glue to first map derivations to their names.
