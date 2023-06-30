From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: Add wrapper
Date: Fri, 30 Jun 2023 07:06:39 +0000
Message-ID: <240246.rc1247513428@nixpkgs.nixlore.dev>
In-Reply-To: <240246.rc1246953798@nixpkgs.nixlore.dev>
References: <240246@nixpkgs.nixlore.dev> <240246.rc1246953798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240246#discussion_r1247513428
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/xonsh/default.nix b/pkgs/shells/xonsh/default.nix
> @@ -90,5 +77,6 @@ python3Packages.buildPythonApplication rec {
>  
>    passthru = {
>      shellPath = "/bin/xonsh";

> It does inherit `passthru` so I'm not sure why you're seeing this.

No, it doesn't.

```
nix-repl> legacyPackages.x86_64-linux.xonsh.passthru
{ }
```

> That error comes from `nixos/lib/utils.nix`. I copy pasted from there to make this minimal case:
> 
> ```nix
> let
>   pkgs = import ./. { };
>   inherit (pkgs) lib;
>   inherit (lib) types;
> 
>   toShellPath = shell:
>     if types.shellPackage.check shell then
>       "/run/current-system/sw${shell.shellPath}"
>     else if types.package.check shell then
>       throw "${shell} is not a shell package"
>     else
>       shell;
> 
> in toShellPath pkgs.xonsh
> ```
> 
> which works.

I also tried this on your branch. It throws the error.
