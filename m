From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchzip: accept urls
Date: Tue, 06 Apr 2021 10:46:19 +0000
Message-ID: <118530.rc607740971@nixpkgs.nixlore.dev>
In-Reply-To: <118530.patch.9f78dd4a1cb4@nixpkgs.nixlore.dev>
References: <118530@nixpkgs.nixlore.dev> <118530.patch.9f78dd4a1cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118530#discussion_r607740971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
> @@ -5,16 +5,20 @@
> [...]
>  , name ? "source"
>  , ... } @ args:
>  
> -(fetchurl ({
> +(fetchurl (let
> +  # TODO: don't assume all basenames in urls are the same
> +  basename = baseNameOf (if url != "" then url else lib.elemAt urls 0);
> +in{

```suggestion
(fetchurl (let
  basename = baseNameOf (if url != "" then url else lib.elemAt urls 0);
in {
```
