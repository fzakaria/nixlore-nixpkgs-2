From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Wed, 20 Jul 2022 15:05:13 +0000
Message-ID: <181900.rc925723438@nixpkgs.nixlore.dev>
In-Reply-To: <181900.rc924756003@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev> <181900.rc924756003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#discussion_r925723438
X-GitHub-Login: abathur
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

I guess it does ~work, but only because `$echo` expands to the empty string (i.e., you can test this by running `export echo=echo` before invoking the `-d` option), and `curl` is still the first word in the command. 

Patching `$echo ` out would probably be the better fix (resholve won't be properly replacing this instance of `curl` otherwise).

I don't see an obvious way to report this back upstream.
