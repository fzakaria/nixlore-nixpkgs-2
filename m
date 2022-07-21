From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Thu, 21 Jul 2022 02:03:26 +0000
Message-ID: <181900.rc926188147@nixpkgs.nixlore.dev>
In-Reply-To: <181900.rc924756003@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev> <181900.rc924756003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#discussion_r926188147
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
> @@ -1,26 +1,31 @@
> [...]
> +    runHook postInstall
>    '';
>  
> +  solutions.default = {
> +    scripts = [ "bin/ix" ];
> +    interpreter = runtimeShell;
> +    inputs = [ curl ];
> +    keep."$echo" = true;

I've patched it out.
