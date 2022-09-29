From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Thu, 29 Sep 2022 17:36:55 +0000
Message-ID: <192667.rc983848017@nixpkgs.nixlore.dev>
In-Reply-To: <192667.rc979292192@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.rc979292192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r983848017
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,44 @@
> [...]
> +    '';
> +
> +    programs.fish.interactiveShellInit = ''
> +      direnv hook fish | source
> +    '';
> +
> +    # nix options for derivations to persist garbage collection
> +    nix.settings.keep-outputs = true;

I think `mkDefault` should only be used if the option can be changed without breaking anything. In this case setting `false` would break nix-direnv though, so if the user wants to do that they should have to use `mkForce`, meaning we have to use the default priority (without `mkDefault`) here. Does that make sense?
