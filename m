From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] detect-secrets: 0.12.4 -> 0.14.3
Date: Mon, 28 Dec 2020 18:40:25 +0000
Message-ID: <107820.rc549448584@nixpkgs.nixlore.dev>
In-Reply-To: <107820.patch.b5ce0eaa831f@nixpkgs.nixlore.dev>
References: <107820@nixpkgs.nixlore.dev> <107820.patch.b5ce0eaa831f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107820#discussion_r549448584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/detect-secrets/default.nix b/pkgs/development/tools/detect-secrets/default.nix
> @@ -1,21 +1,42 @@
> [...]
> +  propagatedBuildInputs = [ pyyaml requests ]
>      ++ lib.optionals isPy27 [ configparser enum34 future functools32 ];
>  
> -  checkInputs = [ mock pytest unidiff ];
> +  checkInputs = [
> +    mock
> +    pyahocorasick
> +    pytest

Can we use pythonCheckPhase?
