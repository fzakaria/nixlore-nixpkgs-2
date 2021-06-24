From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-kernel: Enable BTF
Date: Thu, 24 Jun 2021 11:44:07 +0000
Message-ID: <127922.rc657871950@nixpkgs.nixlore.dev>
In-Reply-To: <127922.patch.34150f86c0a6@nixpkgs.nixlore.dev>
References: <127922@nixpkgs.nixlore.dev> <127922.patch.34150f86c0a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127922#discussion_r657871950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -35,7 +35,9 @@ let
>    options = {
>  
>      debug = {
> -      DEBUG_INFO                = if (features.debug or false) then yes else no;
> +      # Necessary for BTF
> +      DEBUG_INFO                = yes;

```suggestion
      DEBUG_INFO                = if (features.debug or (whenAtLeast "5.2" yes) or false) then yes else no;
```
