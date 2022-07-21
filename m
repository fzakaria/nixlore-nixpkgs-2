From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Thu, 21 Jul 2022 02:08:44 +0000
Message-ID: <181900.rc926190096@nixpkgs.nixlore.dev>
In-Reply-To: <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev> <181900.patch.0dd53c79dcbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#discussion_r926190096
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ix/default.nix b/pkgs/tools/misc/ix/default.nix
> @@ -15,15 +15,16 @@ resholve.mkDerivation {
> [...]
>  
>      runHook postInstall
>    '';
>  
>    solutions.default = {
>      scripts = [ "bin/ix" ];
> -    interpreter = runtimeShell;
> +    interpreter = "${lib.getBin bash}/bin/bash";

```suggestion
    interpreter = "${lib.getExe bash}";
```
