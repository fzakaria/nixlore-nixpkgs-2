From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpwquality: 1.4.2 -> 1.4.4
Date: Wed, 23 Mar 2022 03:02:40 +0000
Message-ID: <161652.rc832805123@nixpkgs.nixlore.dev>
In-Reply-To: <161652.patch.4a2da4208aec@nixpkgs.nixlore.dev>
References: <161652@nixpkgs.nixlore.dev> <161652.patch.4a2da4208aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161652#discussion_r832805123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpwquality/default.nix b/pkgs/development/libraries/libpwquality/default.nix
> @@ -1,36 +1,57 @@
> [...]
>  
> -  patches = lib.optional stdenv.hostPlatform.isStatic [
> -    (fetchpatch {
> -      name = "static-build.patch";
> -      url = "https://github.com/libpwquality/libpwquality/pull/40.patch";
> -      sha256 = "1ypccq437wxwgddd98cvd330jfm7jscdlzlyxgy05g6yzrr68xyk";
> -    })
> +  patches = lib.optionals enablePython [

```suggestion
  patches = [
```
lets prevent bit rot
