From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwndbg: 2022.12.19 -> 2023.07.17
Date: Thu, 20 Jul 2023 15:08:46 +0000
Message-ID: <222046.rc1269605879@nixpkgs.nixlore.dev>
In-Reply-To: <222046.patch.2af84e4c17fe@nixpkgs.nixlore.dev>
References: <222046@nixpkgs.nixlore.dev> <222046.patch.2af84e4c17fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222046#discussion_r1269605879
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/pwndbg/default.nix b/pkgs/development/tools/misc/pwndbg/default.nix
> @@ -7,17 +7,20 @@
>  }:
>  
>  let
> -  pythonPath = with python3.pkgs; makePythonPath [
> +  venv = python3.withPackages (p: with p; [

```suggestion
  pyEnv = python3.withPackages (ps: with ps; [
```
that's more standard naming
