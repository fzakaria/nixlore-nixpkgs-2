From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbspy: add an update script
Date: Fri, 03 Feb 2023 15:04:15 +0000
Message-ID: <180197.rc1095903516@nixpkgs.nixlore.dev>
In-Reply-To: <180197.patch.eed77024a3cd@nixpkgs.nixlore.dev>
References: <180197@nixpkgs.nixlore.dev> <180197.patch.eed77024a3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180197#discussion_r1095903516
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rbspy/default.nix b/pkgs/development/tools/rbspy/default.nix
> @@ -43,6 +44,10 @@ rustPlatform.buildRustPackage rec {
>  
>    nativeBuildInputs = [ ruby which ];
>  
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };

```suggestion
  passthru.updateScript = nix-update-script { };
```

`attrPath` is no longer required.
