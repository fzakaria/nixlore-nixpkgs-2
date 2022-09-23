From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNuGet: add support for sri hashes
Date: Fri, 23 Sep 2022 20:10:19 +0000
Message-ID: <192656.rc979031641@nixpkgs.nixlore.dev>
In-Reply-To: <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
References: <192656@nixpkgs.nixlore.dev> <192656.patch.aefcb9ca4b82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192656#discussion_r979031641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetchnuget/default.nix b/pkgs/build-support/dotnet/fetchnuget/default.nix
> @@ -4,16 +4,20 @@ attrs @
> [...]
>  , sha256 ? ""
>  , md5 ? ""
>  , ...
>  }:
>  if md5 != "" then
> -  throw "fetchnuget does not support md5 anymore, please use sha256"
> +  throw "fetchnuget does not support md5 anymore, please use sha256/sha512"
> +else if hash != "" && (sha256 != "" || sha512 != "") then

```suggestion
else if hash != "" && sha256 != "" then
```
