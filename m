From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: deprecate phases
Date: Mon, 28 Feb 2022 05:05:12 +0000
Message-ID: <161270.rc815582081@nixpkgs.nixlore.dev>
In-Reply-To: <161270.patch.63a37b844cc5@nixpkgs.nixlore.dev>
References: <161270@nixpkgs.nixlore.dev> <161270.patch.63a37b844cc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161270#discussion_r815582081
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -98,6 +98,7 @@ rec {
>  
>        doSign = localSystem.isAarch64 && last != null;
>        doUpdateAutoTools = localSystem.isAarch64 && last != null;
> +      runCommandLocal = last.pkgs.runCommandLocal;

```suggestion
      inherit (last.pkgs) runCommandLocal;
```
