From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Mon, 25 Oct 2021 08:37:37 +0000
Message-ID: <142602.rc735377840@nixpkgs.nixlore.dev>
In-Reply-To: <142602.patch.e7dbe3bd2017@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.patch.e7dbe3bd2017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r735377840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -84,11 +84,12 @@ stdenv.mkDerivation {
>    NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
>                + lib.optionalString (stdenv.isFreeBSD) "-lthr";
>  
> -  configureFlags = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +  configureFlags = [
> +    "ac_cv_prog_CURL_CONFIG=${lib.getDev curl.dev}/bin/curl-config"

```suggestion
    "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
```
