From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oracle-instantclient, odpic: add aarch64
Date: Thu, 13 Oct 2022 21:09:50 +0000
Message-ID: <195676.rc995125545@nixpkgs.nixlore.dev>
In-Reply-To: <195676.patch.da927920cfb4@nixpkgs.nixlore.dev>
References: <195676@nixpkgs.nixlore.dev> <195676.patch.da927920cfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195676#discussion_r995125545
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -50,24 +64,25 @@ let
> [...]
> -    (optionalString (arch == "linux.x64" || arch == "macos.x64") "dbru") + # ¯\_(ツ)_/¯
> -    ".zip";
> +    "dbru.zip"; # ¯\_(ツ)_/¯
>  
>    # fetcher for the non clickthrough artifacts
>    fetcher = srcFilename: hash: fetchurl {
> -    url = "https://download.oracle.com/otn_software/${shortArch}/instantclient/193000/${srcFilename}";
> +    url = "https://download.oracle.com/otn_software/${shortArch}/instantclient/${directory}/${srcFilename}";

```suggestion
    url = "https://download.oracle.com/otn_software/${shortArch}/instantclient/${builtins.replaceStrings ["."] [""] version}/${srcFilename}";
```
