From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: switch to python3 fork
Date: Sat, 11 Sep 2021 20:09:44 +0000
Message-ID: <137089.rc706664381@nixpkgs.nixlore.dev>
In-Reply-To: <137089.rc706655216@nixpkgs.nixlore.dev>
References: <137089@nixpkgs.nixlore.dev> <137089.rc706655216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137089#discussion_r706664381
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
> @@ -49,11 +49,13 @@ buildPythonApplication rec {
>    '';
>  
>    checkPhase = ''
> -    PYTHONPATH=. py.test
> +    runHook preCheck
> +    PYTHONPATH=$PYTHONPATH:. py.test

I'm not familiar with this, what's the difference?
