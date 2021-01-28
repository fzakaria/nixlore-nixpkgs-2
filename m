From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwup: 1.5.2 -> 1.8.3
Date: Thu, 28 Jan 2021 12:51:57 +0000
Message-ID: <111006.rc566070098@nixpkgs.nixlore.dev>
In-Reply-To: <111006.patch.4630d6f37b5d@nixpkgs.nixlore.dev>
References: <111006@nixpkgs.nixlore.dev> <111006.patch.4630d6f37b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111006#discussion_r566070098
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fwup/default.nix b/pkgs/tools/misc/fwup/default.nix
> @@ -1,26 +1,49 @@
> [...]
> -    sha256 = "05sjdlh450hk474a44yr6kz9dzx72jfxpi1krxbd0pdizlmfypsg";
> +    sha256 = "sha256-ayfcnIZ7MuBsCy1giwmY2D2C6AukwS+fevmXqGa4c1w=";
>    };
>  
>    doCheck = true;
> +
> +  checkInputs = [ which xdelta ];
> +

It's more canonical to put `checkInputs` after build inputs (so here after `propagatedBuildInputs`). Yes, `doCheck` is a bit weirdly placed here, and should go after all inputs ;).
