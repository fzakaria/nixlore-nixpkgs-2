From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add support for conda binary packages
Date: Mon, 17 May 2021 17:22:37 +0000
Message-ID: <123323.rc633718036@nixpkgs.nixlore.dev>
In-Reply-To: <123323.rc633688405@nixpkgs.nixlore.dev>
References: <123323@nixpkgs.nixlore.dev> <123323.rc633688405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123323#discussion_r633718036
X-GitHub-Login: DavHau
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

Some python scripts in conda packages start with this line:
`#!/opt/anaconda1anaconda2anaconda3/bin/python`
