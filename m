From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/programs/dconf: redesign profiles
Date: Thu, 06 Apr 2023 20:24:52 +0000
Message-ID: <189099.rc1160226603@nixpkgs.nixlore.dev>
In-Reply-To: <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
References: <189099@nixpkgs.nixlore.dev> <189099.patch.0967cce18586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189099#discussion_r1160226603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dconf.nix b/nixos/modules/programs/dconf.nix
> @@ -1,56 +1,55 @@
> [...]
> +        pkgs.dconf-utils.mkDconfDb "${pkgs.writeTextDir "dconf/db" (lib.generators.toDconfINI val)}/dconf"
> +      else val;
> +    in "file-db:${db}";
>  in
>  {
> -  ###### interface
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "programs" "dconf" "packages" ] "This option is not supported anymore, you should use `programs.dconf.profiles.<profile>.databases` instead.")

We canno use mkRenamedOption here?
