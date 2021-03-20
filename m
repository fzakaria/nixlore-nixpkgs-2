From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix wrapper to include python dependencies
Date: Sat, 20 Mar 2021 17:02:33 +0000
Message-ID: <116209.rc598134815@nixpkgs.nixlore.dev>
In-Reply-To: <116209.patch.1a0cda55e3e7@nixpkgs.nixlore.dev>
References: <116209@nixpkgs.nixlore.dev> <116209.patch.1a0cda55e3e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116209#discussion_r598134815
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pure-maps/default.nix b/pkgs/applications/misc/pure-maps/default.nix
> @@ -32,8 +35,9 @@ mkDerivation rec {
>  
>    dontWrapQtApps = true;
>    postInstall = ''
> +    buildPythonPath "$out/share $pythonPath"
>      wrapQtApp $out/bin/pure-maps \
> -      --prefix PYTHONPATH : "$out/share"
> +      --prefix PYTHONPATH : "$out/share:$program_PYTHONPATH"

Isn't `$out/share` already in `$program_PYTHONPATH`?
