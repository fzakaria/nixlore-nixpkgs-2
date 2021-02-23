From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] playonlinux: making it work at runtime
Date: Tue, 23 Feb 2021 23:02:30 +0000
Message-ID: <112093.rc581453070@nixpkgs.nixlore.dev>
In-Reply-To: <112093.patch.4883df8bc56e@nixpkgs.nixlore.dev>
References: <112093@nixpkgs.nixlore.dev> <112093.patch.4883df8bc56e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112093#discussion_r581453070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/playonlinux/default.nix b/pkgs/applications/misc/playonlinux/default.nix
> @@ -68,15 +72,25 @@ in stdenv.mkDerivation {
> [...]
> +
>    nativeBuildInputs = [ makeWrapper ];
>  
> +  preBuild = ''
> +    makeFlagsArray+=(PYTHON="python -m py_compile")
> +  '';
> +
> +

```suggestion
  '';

```
