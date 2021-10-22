From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Fri, 22 Oct 2021 11:10:34 +0000
Message-ID: <141477.rc734447347@nixpkgs.nixlore.dev>
In-Reply-To: <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r734447347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -38,13 +70,24 @@ buildGoModule rec {
> [...]
>    excludedPackages = [ "documentation/prometheus-mixin" ];
>  
> -  postPatch = ''
> -    ln -s ${webui.node_modules} web/ui/react-app/node_modules
> +  nativeBuildInputs = [ nodejs ];
> +
> +  # TODO(eyJhb): This should be in the correct phases again....
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
