From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Sun, 22 May 2022 12:50:41 +0000
Message-ID: <172928.rc878857009@nixpkgs.nixlore.dev>
In-Reply-To: <172928.rc878779413@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev> <172928.rc878779413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#discussion_r878857009
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -8,32 +19,70 @@ let
> [...]
>      runHook postInstall
>    '';
>  
> +  # Do not attempt generating a tarball for element-web again.
> +  # note: `doDist = false;` does not work.
> +  distPhase = ''
> +    true
> +  '';

I think @Artturing was saying then people could move from `distPhase = "true";` to `doDist = false;` once its fixed
