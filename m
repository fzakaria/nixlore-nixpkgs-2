From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/direnv: init
Date: Sat, 24 Sep 2022 19:14:16 +0000
Message-ID: <192667.rc979292192@nixpkgs.nixlore.dev>
In-Reply-To: <192667.patch.f0726dcd69ba@nixpkgs.nixlore.dev>
References: <192667@nixpkgs.nixlore.dev> <192667.patch.f0726dcd69ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192667#discussion_r979292192
X-GitHub-Login: ck3d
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

I prefer to use lib.mkDefault instead.
