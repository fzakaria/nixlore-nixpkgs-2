From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minizinc: enable gecode and cbc solvers by default
Date: Thu, 01 Jun 2023 12:42:19 +0000
Message-ID: <228752.rc1213092811@nixpkgs.nixlore.dev>
In-Reply-To: <228752.patch.44a331ac331e@nixpkgs.nixlore.dev>
References: <228752@nixpkgs.nixlore.dev> <228752.patch.44a331ac331e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228752#discussion_r1213092811
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/minizinc/default.nix b/pkgs/development/tools/minizinc/default.nix
> @@ -1,17 +1,43 @@
> [...]
> -    rev = version;
> +    rev = finalAttrs.version;
>      sha256 = "sha256-Zq5gAwe9IQmknSDilFyHhSk5ZCQ8EfBOiM6Oef2WxYg=";
>    };
> 
> +  postInstall = ''
> +    mkdir -p $out/share/minizinc/solvers/
> +    cat << EOF > $out/share/minizinc/solvers/gecode.msc

I'm wondering if having this hard-coded here is a good idea. Wouldn't it be better to have an external JSON file?

And to replace strings inside you could use `jq`?
