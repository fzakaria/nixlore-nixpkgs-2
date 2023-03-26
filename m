From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add withConfig function in passthru
Date: Sun, 26 Mar 2023 23:53:05 +0000
Message-ID: <223172.rc1148676883@nixpkgs.nixlore.dev>
In-Reply-To: <223172.rc1148629200@nixpkgs.nixlore.dev>
References: <223172@nixpkgs.nixlore.dev> <223172.rc1148629200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223172#discussion_r1148676883
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -153,4 +153,12 @@ in
> [...]
> -  }
> +  };
> +in
> +  nvim.overrideAttrs(oa: {
> +
> +    passthru = {
> +      # returns a wrapped neovim with everything needed
> +      withConfig = callPackage ./wrapper.nix { } nvim;

yes I would like to make wrapNeovimUnstable the default (the difference is you can pass plugins along with their config).
