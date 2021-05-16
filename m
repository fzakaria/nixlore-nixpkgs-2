From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.pki: handle PEMs w/o a final newline
Date: Sun, 16 May 2021 23:57:21 +0000
Message-ID: <123272.rc633157968@nixpkgs.nixlore.dev>
In-Reply-To: <123272.patch.348858f29713@nixpkgs.nixlore.dev>
References: <123272@nixpkgs.nixlore.dev> <123272.patch.348858f29713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123272#discussion_r633157968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
> @@ -10,15 +10,11 @@ let
> [...]
> -      preferLocalBuild = true;
> -     }
> -    ''
> -      cat $files > $out
> -    '';
> +  caCertificates = pkgs.runCommand "ca-certificates.crt" {
> +    files = cfg.certificateFiles ++
> +            [ (builtins.toFile "extra.crt" (concatStringsSep "\n" cfg.certificates)) ];

```suggestion
    files = cfg.certificateFiles ++ [ (builtins.toFile "extra.crt" (concatStringsSep "\n" cfg.certificates)) ];
```
```suggestion
    files = cfg.certificateFiles
      ++ [ (builtins.toFile "extra.crt" (concatStringsSep "\n" cfg.certificates)) ];
```
