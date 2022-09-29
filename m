From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Thu, 29 Sep 2022 19:39:10 +0000
Message-ID: <192667.rc983952810@nixpkgs.nixlore.dev>
In-Reply-To: <192667.rc979292192@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.rc979292192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r983952810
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

I guess it would only break the GC-rooting functionality of nix-direnv though, not the caching mechanism overall. Relates to https://github.com/NixOS/nixpkgs/pull/192667#issuecomment-1262652503 as well
