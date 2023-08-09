From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Waf: refactor
Date: Wed, 09 Aug 2023 15:27:21 +0000
Message-ID: <243758.rc1288724495@nixpkgs.nixlore.dev>
In-Reply-To: <243758.rc1288553546@nixpkgs.nixlore.dev>
References: <243758@nixpkgs.nixlore.dev> <243758.rc1288553546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243758#discussion_r1288724495
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
> @@ -1,44 +1,71 @@
> [...]
> +  buildInputs = [
> +    # waf executable uses `#!/usr/bin/env python`
> +    python3
> +  ];
>  
> -  # waf bin has #!/usr/bin/env python
> -  buildInputs = [ python3 ];
> +  strictDeps = true;

> This is just a line moving around in the diff.
> 
> Also, as far as I remember, strictDeps is not default on Nixpkgs. There is even a warning on NixOS about mass rebuilds when it is set globally.

Fair enough.
