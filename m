From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add parinfer-rust
Date: Thu, 06 Jan 2022 18:13:51 +0000
Message-ID: <153215.rc779757219@nixpkgs.nixlore.dev>
In-Reply-To: <153215.patch.4639505ef423@nixpkgs.nixlore.dev>
References: <153215@nixpkgs.nixlore.dev> <153215.patch.4639505ef423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153215#discussion_r779757219
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -515,6 +516,11 @@ self: super: {
>      configurePhase = "cd vim";
>    });
>  
> +  parinfer-rust = buildVimPluginFrom2Nix {
> +    src = parinfer-rust;
> +    inherit (parinfer-rust) version pname;
> +  };

Package already exports it, and the runtime is smaller
```suggestion
  parinfer-rust = pkgs.parinfer-rust;
```
