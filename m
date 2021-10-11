From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add lfs option to allow enabling and installing lfs easily
Date: Mon, 11 Oct 2021 13:28:42 +0000
Message-ID: <141255.rc726118767@nixpkgs.nixlore.dev>
In-Reply-To: <141255.patch.c84b55bbe686@nixpkgs.nixlore.dev>
References: <141255@nixpkgs.nixlore.dev> <141255.patch.c84b55bbe686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141255#discussion_r726118767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -31,15 +31,40 @@ in
> [...]
> +      environment.etc.gitconfig = mkIf (cfg.config != {}) {
> +        text = generators.toGitINI cfg.config;
> +      };
> +    })
> +    (mkIf cfg.lfs.enable {
> +      environment.systemPackages = [ cfg.lfs.package ];
> +      programs.git.config = {
> +        "filter \"lfs\"" = {

```suggestion
        ''filter "lfs"'' = {
```
not sure which one is nicer.
