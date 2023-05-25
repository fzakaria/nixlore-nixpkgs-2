From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taco: init at 02-08-2022_unstable
Date: Thu, 25 May 2023 11:42:49 +0000
Message-ID: <233834.rc1205391871@nixpkgs.nixlore.dev>
In-Reply-To: <233834.patch.a615eb5a75f5@nixpkgs.nixlore.dev>
References: <233834@nixpkgs.nixlore.dev> <233834.patch.a615eb5a75f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233834#discussion_r1205391871
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11799,6 +11799,11 @@ self: super: with self; {
>  
>    tabview = callPackage ../development/python-modules/tabview { };
>  
> +  taco = toPythonModule (callPackage ../development/libraries/taco {
> +    inherit python3;

```suggestion
  taco = toPythonModule (pkgs.taco.override {
    inherit (self) python;
```
Does this work? That construction is widely used in `python-packages.nix`.
