From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netcoredbg: 2.0.0-895 -> 2.2.0-961
Date: Wed, 08 Mar 2023 10:10:04 +0000
Message-ID: <217815.rc1129214325@nixpkgs.nixlore.dev>
In-Reply-To: <217815.patch.c0a2b57e200e@nixpkgs.nixlore.dev>
References: <217815@nixpkgs.nixlore.dev> <217815.patch.c0a2b57e200e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217815#discussion_r1129214325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/netcoredbg/default.nix b/pkgs/development/tools/misc/netcoredbg/default.nix
> @@ -51,28 +50,42 @@ let
> [...]
> +    # darwin won't work unless we link all files
> +    ln -s $out/share/netcoredbg/* "$out/bin/"
>    '';
>  
>    passthru = {
>      inherit (managed) fetch-deps;
> +
> +    updateScript = [ ./update.sh pname version meta.homepage ];

I am not sure if that works or not
