From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sat, 25 Feb 2023 18:46:21 +0000
Message-ID: <207766.rc1117962049@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#discussion_r1117962049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/default.nix b/pkgs/development/tools/electron/default.nix
> @@ -1,171 +1,96 @@
> [...]
> -  mkElectron = import ./generic.nix args;
> +  info = lib.importJSON ./info.json;
>  in
> -rec {
>  
> -  electron = electron_23;
> +(chromium.override { channel = "electron_23"; }).mkDerivation (base: rec {
> +  name = "electron";

```suggestion
  pname = "electron";
```
