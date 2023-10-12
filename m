From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xssstate: refactor drv and add `meta.mainProgram`
Date: Thu, 12 Oct 2023 15:59:12 +0000
Message-ID: <259473.rc1357044211@nixpkgs.nixlore.dev>
In-Reply-To: <259473.patch.119714f57871@nixpkgs.nixlore.dev>
References: <259473@nixpkgs.nixlore.dev> <259473.patch.119714f57871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259473#discussion_r1357044211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xssstate/default.nix b/pkgs/tools/X11/xssstate/default.nix
> @@ -4,29 +4,33 @@
> [...]
>      rev = "5d8e9b49ce2970f786f1e5aa12bbaae83900453f";
>      hash = "sha256-Aor12tU1I/qNZCdBhZcvNK1FWFh0HYK8CEI29X5yoeA=";
>    };
>  
> -  makeFlags = [ "VERSION=${version}" ];
> +  installFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "VERSION=${finalAttrs.version}"

I would intuivly just write them into makeFlags to make updates easier
