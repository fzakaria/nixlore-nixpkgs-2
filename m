From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Sun, 22 May 2022 02:04:53 +0000
Message-ID: <172928.rc878781761@nixpkgs.nixlore.dev>
In-Reply-To: <172928.rc878779413@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev> <172928.rc878779413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#discussion_r878781761
X-GitHub-Login: dotlambda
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

It wouldn't because almost no package specifies `doDist`.
