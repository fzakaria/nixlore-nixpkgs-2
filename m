From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] blesh: init module
Date: Tue, 15 Nov 2022 23:57:41 +0000
Message-ID: <201345.rc1023371659@nixpkgs.nixlore.dev>
In-Reply-To: <201345@nixpkgs.nixlore.dev>
References: <201345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201345#discussion_r1023371659
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/bash/blesh.nix b/nixos/modules/programs/bash/blesh.nix
> @@ -0,0 +1,18 @@
> [...]
> +  options = {
> +    programs.bash.blesh.enable = mkEnableOption (mdDoc "blesh");
> +  };
> +
> +  config = {
> +    programs.bash.interactiveShellInit = optionalString cfg.enable mkMerge [ (mkBefore ''
> +      source ${pkgs.blesh}/share/ble.sh --noattach
> +    '') (mkAfter ''

```suggestion
    '')
    (mkAfter ''
```
