From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: fix static linking
Date: Fri, 15 Jan 2021 08:51:33 +0000
Message-ID: <109112.rc558064262@nixpkgs.nixlore.dev>
In-Reply-To: <109112.patch.c938459ce0e8@nixpkgs.nixlore.dev>
References: <109112@nixpkgs.nixlore.dev> <109112.patch.c938459ce0e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109112#discussion_r558064262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -36,7 +36,8 @@ stdenv.mkDerivation rec {
>    # TODO: Remove the musl patches when
>    #         https://github.com/linux-audit/audit-userspace/pull/25
>    #       is available with the next release.
> -  patches = stdenv.lib.optional stdenv.hostPlatform.isMusl [
> +  patches = [ ./patches/weak-symbols.patch ] ++
> +  stdenv.lib.optional stdenv.hostPlatform.isMusl [

```suggestion
  patches = [ ./patches/weak-symbols.patch ]
  ++ stdenv.lib.optional stdenv.hostPlatform.isMusl [
```
