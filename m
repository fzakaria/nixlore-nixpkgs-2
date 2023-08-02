From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seer: patch hardcoded gdb paths
Date: Wed, 02 Aug 2023 00:32:37 +0000
Message-ID: <246570.rc1281266341@nixpkgs.nixlore.dev>
In-Reply-To: <246570.patch.bafab528612c@nixpkgs.nixlore.dev>
References: <246570@nixpkgs.nixlore.dev> <246570.patch.bafab528612c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246570#discussion_r1281266341
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/seer/default.nix b/pkgs/development/tools/misc/seer/default.nix
> @@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
>      cd src
>    '';
>  
> +  patchPhase = ''
> +    substituteInPlace src/SeerGdbWidget.cpp --replace  "/usr/bin/gdb" "${gdb}/bin/gdb"
> +    substituteInPlace src/SeerMainWindow.cpp --replace  "/usr/bin/gdb" "${gdb}/bin/gdb"
> +    substituteInPlace src/SeerGdbConfigPage.cpp --replace  "/usr/bin/gdb" "${gdb}/bin/gdb"

```suggestion
    substituteInPlace src/{SeerGdbWidget,SeerMainWindow,SeerGdbConfigPage}.cpp --replace  "/usr/bin/gdb" "${gdb}/bin/gdb"
```
