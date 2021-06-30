From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 30 Jun 2021 00:59:42 +0000
Message-ID: <127736.rc661057803@nixpkgs.nixlore.dev>
In-Reply-To: <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev> <127736.patch.b39d47963152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#discussion_r661057803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -980,27 +1004,30 @@ configurePhase() {
> [...]
>  
> -    # Add --disable-dependency-tracking to speed up some builds.
> -    if [ -z "${dontAddDisableDepTrack:-}" ]; then
> -        if [ -f "$configureScript" ] && grep -q dependency-tracking "$configureScript"; then
> -            configureFlags="--disable-dependency-tracking $configureFlags"
> +    if [ -f "$configureScript" ]; then
> +        # Add --disable-dependency-tracking to speed up some builds.
> +        if [ -z "${dontAddDisableDepTrack:-}" ]; then

```suggestion
        if [[ -z ${dontAddDisableDepTrack:-} ]]; then
```
