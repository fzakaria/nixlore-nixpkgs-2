From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doas: add options for sudo shim
Date: Fri, 12 May 2023 13:44:16 +0000
Message-ID: <228387.rc1192398570@nixpkgs.nixlore.dev>
In-Reply-To: <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
References: <228387@nixpkgs.nixlore.dev> <228387.patch.eb2b42aea55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228387#discussion_r1192398570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/doas.nix b/nixos/modules/security/doas.nix
> @@ -236,57 +245,67 @@ in
> [...]
> +      environment.etc."doas.conf" = {
> +        source = pkgs.runCommand "doas-conf"
> +          {
> +            src = pkgs.writeText "doas-conf-in" ''
> +              # To modify this file, set the NixOS options
> +              # `security.doas.extraRules` or `security.doas.extraConfig`. To
> +              # completely replace the contents of this file, use
> +              # `environment.etc."doas.conf"`.

```suggestion
              # To modify this file, set the NixOS options `security.doas.extraRules` or `security.doas.extraConfig`.
              # To completely replace the contents of this file, use `environment.etc."doas.conf"`.
```
lets make that a bit more readable, we don't need to be afraid of slightly over 80 characters
