From: "DarthPJB" <DarthPJB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per-user packages fail to install with altered user.name
Date: Tue, 26 Jan 2021 18:22:03 +0000
Message-ID: <107353.c767735543@nixpkgs.nixlore.dev>
In-Reply-To: <107353@nixpkgs.nixlore.dev>
References: <107353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107353#issuecomment-767735543
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The code for per-user packages wrongly uses the `config.users.users` attribute name instead of the actual user name. This patch should fix the issue:
> 
> ```diff
> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> index e90a7d567d4..f1503f9b392 100644
> --- a/nixos/modules/config/users-groups.nix
> +++ b/nixos/modules/config/users-groups.nix
> @@ -568,7 +568,7 @@ in {
>      # Install all the user shells
>      environment.systemPackages = systemShells;
>  
> -    environment.etc = (mapAttrs' (name: { packages, ... }: {
> +    environment.etc = (mapAttrs' (_: { packages, name, ... }: {
>        name = "profiles/per-user/${name}";
>        value.source = pkgs.buildEnv {
>          name = "user-environment";
> ```

Wow, that is; absolutely amazing to me - learning

Thank you so much @4z3
