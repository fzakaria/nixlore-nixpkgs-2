From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Fri, 24 Jun 2022 14:13:19 +0000
Message-ID: <178289.rc906107432@nixpkgs.nixlore.dev>
In-Reply-To: <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev> <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#discussion_r906107432
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -39,31 +41,23 @@
> [...]
>    };
> +
>    unpackCmd = "dpkg -x $src .";
>    sourceRoot = ".";
>  
> -  postUnpack = lib.optionalString (version == "11.1.0.9505") ''
> -    # distribution is missing libjsapiservice.so, so we should not let
> +  postUnpack = lib.optionalString (version == "11.1.0.11664") ''

```suggestion
  postUnpack = ''
```
if we bump this everytime we don't need the condition
