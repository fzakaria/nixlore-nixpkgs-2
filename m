From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scdoc: refactor
Date: Wed, 02 Aug 2023 12:17:30 +0000
Message-ID: <245649.rc1281822763@nixpkgs.nixlore.dev>
In-Reply-To: <245649.patch.13ce1e45e123@nixpkgs.nixlore.dev>
References: <245649@nixpkgs.nixlore.dev> <245649.patch.13ce1e45e123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245649#discussion_r1281822763
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/scdoc/default.nix b/pkgs/tools/typesetting/scdoc/default.nix
> @@ -1,38 +1,41 @@
> [...]
> +      --replace "-static" ""
>    '';
>  
> -  makeFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> -    "HOST_SCDOC=${buildPackages.scdoc}/bin/scdoc"
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [

```suggestion
  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```
