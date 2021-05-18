From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Tue, 18 May 2021 08:56:32 +0000
Message-ID: <123323.rc634182576@nixpkgs.nixlore.dev>
In-Reply-To: <123323.rc633688405@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.rc633688405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r634182576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/conda-install-hook.sh b/pkgs/development/interpreters/python/hooks/conda-install-hook.sh
> @@ -0,0 +1,32 @@
> [...]
> +    else
> +      cp -r . $out
> +      rm $out/env-vars
> +    fi
> +
> +    # remove condas place holder for the interpreter path.
> +    if [ -e $out/bin ]; then
> +      find $out/bin -type f -exec sed -i "s|/opt/anaconda1anaconda2anaconda3||g" {} \;

> Separator at what place?

``/opt/anaconda1anaconda2anaconda3`` looks very strange. I thought it would need to be ``/opt/anaconda1,/opt/anaconda2,/opt/anaconda3``
