From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: R Package Support
Date: Thu, 09 Feb 2023 00:09:11 +0000
Message-ID: <208446.rc1100818294@nixpkgs.nixlore.dev>
In-Reply-To: <208446.patch.160c69b8d313@nixpkgs.nixlore.dev>
References: <208446@nixpkgs.nixlore.dev> <208446.patch.160c69b8d313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208446#discussion_r1100818294
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -1,69 +1,111 @@
> [...]
> +      mkdir $out/library
> +      export R_LIBS_SITE="$out/library:$R_LIBS_SITE''${R_LIBS_SITE:+:}"
> +      make install -l $out/library
> +    '' + ''
> +      runHook postInstall
> +    '';
> +
> +  # either the propagated build inputs aren't working or there aren't any. needs review

I think this comment isn't valid anymore?
```suggestion
```
