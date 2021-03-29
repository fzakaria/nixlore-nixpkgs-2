From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyspread: fix build and simplify expression
Date: Mon, 29 Mar 2021 08:45:42 +0000
Message-ID: <117906.rc603114423@nixpkgs.nixlore.dev>
In-Reply-To: <117906.rc602926584@nixpkgs.nixlore.dev>
References: <117906@nixpkgs.nixlore.dev> <117906.rc602926584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117906#discussion_r603114423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pyspread/default.nix b/pkgs/applications/office/pyspread/default.nix
> @@ -1,42 +1,46 @@
> [...]
> +    wrapQtAppsHook
> +  ];
> +
> +  buildInputs = [
> +    qtsvg
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

That's what I mean with python package. If you want to override `python3.pkgs.xyz`, you need to use `python3.override { packageOverrides = ... }`.
