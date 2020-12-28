From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: misc fixes
Date: Mon, 28 Dec 2020 20:20:19 +0000
Message-ID: <107778.rc549475512@nixpkgs.nixlore.dev>
In-Reply-To: <107778.patch.d7d6f5507c9b@nixpkgs.nixlore.dev>
References: <107778@nixpkgs.nixlore.dev> <107778.patch.d7d6f5507c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107778#discussion_r549475512
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -22,29 +26,32 @@ buildGoPackage rec {
> [...]
> -    done
> -
> -    make man
> +    install -Dm555 bin/* -t $out/bin
>      installManPage man/*.[1-9]
>    '';
>  
> +  # completion installed separately so it can be disabled in docker

```suggestion
  # completion installed separately so it can be disabled in docker
  # (which overrides this derivation)
```
