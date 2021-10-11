From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add lfs option to allow enabling and installing lfs easily
Date: Mon, 11 Oct 2021 15:54:11 +0000
Message-ID: <141255.rc726251549@nixpkgs.nixlore.dev>
In-Reply-To: <141255.patch.c84b55bbe686@nixpkgs.nixlore.dev>
References: <141255@nixpkgs.nixlore.dev> <141255.patch.c84b55bbe686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141255#discussion_r726251549
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/git.nix b/nixos/modules/programs/git.nix
> @@ -31,15 +31,39 @@ in
> [...]
> +  config = mkMerge [
> +    (mkIf cfg.enable {
> +      environment.systemPackages = [ cfg.package ];
> +      environment.etc.gitconfig = mkIf (cfg.config != {}) {
> +        text = generators.toGitINI cfg.config;
> +      };
> +    })
> +    (mkIf cfg.lfs.enable {

```suggestion
    (mkIf (cfg.enable && cfg.lfs.enable) {
```
