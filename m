From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform: setup completion only
Date: Fri, 31 Mar 2023 08:54:24 +0000
Message-ID: <224008.rc1154212459@nixpkgs.nixlore.dev>
In-Reply-To: <224008.rc1153989599@nixpkgs.nixlore.dev>
References: <224008@nixpkgs.nixlore.dev> <224008.rc1153989599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224008#discussion_r1154212459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -34,13 +35,21 @@ let
> [...]
>          # remove all plugins, they are part of the main binary now
>          for i in $out/bin/*; do
>            if [[ $(basename $i) != terraform ]]; then
>              rm "$i"
>            fi
>          done
> +
> +        installShellCompletion --bash --name terraform $completionBashPath

```suggestion
        installShellCompletion --bash --name terraform <(complete -C terraform terraform)
```
so like this? And then we also don't need the bash code above creating the bash variable
