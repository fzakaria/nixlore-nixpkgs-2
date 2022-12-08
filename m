From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 18:26:14 +0000
Message-ID: <175649.rc1043686319@nixpkgs.nixlore.dev>
In-Reply-To: <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev> <175649.patch.11c3127e38da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#discussion_r1043686319
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/stdenv/default.nix b/pkgs/test/stdenv/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +      declare -p wrapperName
> +      echo "env.wrapperName = $wrapperName"
> +      [[ $wrapperName == "CC_WRAPPER" ]] || (echo "wrapperName was not CC_WRAPPER" && false)
> +      touch $out
> +    '';
> +  });
> +
> +  structuredAttrsByDefault = {

```suggestion
  structuredAttrsByDefault = pkgs.lib.recurseIntoAttrs {
```
