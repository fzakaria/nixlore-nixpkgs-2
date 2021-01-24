From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Sun, 24 Jan 2021 22:36:29 +0000
Message-ID: <101071.rc563395908@nixpkgs.nixlore.dev>
In-Reply-To: <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.patch.45e5d726b22d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r563395908
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -121,7 +126,11 @@ let
>        libapparmor.python
>      ];
>  
> -    prePatch = prePatchCommon + ''
> +    prePatch = prePatchCommon +
> +      # Do not build vim file
> +      stdenv.lib.optionalString stdenv.hostPlatform.isMusl ''

```suggestion
      lib.optionalString stdenv.hostPlatform.isMusl ''
```
