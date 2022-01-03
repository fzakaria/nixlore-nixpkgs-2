From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add parinfer-rust
Date: Mon, 03 Jan 2022 00:33:21 +0000
Message-ID: <153215.rc777268638@nixpkgs.nixlore.dev>
In-Reply-To: <153215.patch.4639505ef423@nixpkgs.nixlore.dev>
References: <153215@nixpkgs.nixlore.dev> <153215.patch.4639505ef423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153215#discussion_r777268638
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/overrides.nix b/pkgs/misc/vim-plugins/overrides.nix
> @@ -515,6 +516,12 @@ self: super: {
>      configurePhase = "cd vim";
>    });
>  
> +  parinfer-rust = buildVimPluginFrom2Nix {
> +    pname = "parinfer-rust";
> +    version = parinfer-rust.version;

```suggestion
     inherit (parinfer-rust) pname version;
```
otherwise LGTM
