From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: support hash parameter alongside sha256
Date: Fri, 05 Nov 2021 14:31:59 +0000
Message-ID: <144693.rc743712445@nixpkgs.nixlore.dev>
In-Reply-To: <144693.patch.5c2b1b6a2937@nixpkgs.nixlore.dev>
References: <144693@nixpkgs.nixlore.dev> <144693.patch.5c2b1b6a2937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144693#discussion_r743712445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/default.nix b/pkgs/build-support/fetchgit/default.nix
> @@ -54,6 +54,8 @@ assert deepClone -> leaveDotGit;
>  
>  if md5 != "" then
>    throw "fetchgit does not support md5 anymore, please use sha256"
> +else if hash != "" && sha256 != "" then
> +  throw "Only one of sha256, hash can be set"

```suggestion
  throw "Only one of sha256 or hash can be set"
```
