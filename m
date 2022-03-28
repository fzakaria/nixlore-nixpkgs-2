From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Mon, 28 Mar 2022 14:37:13 +0000
Message-ID: <165756.rc836504978@nixpkgs.nixlore.dev>
In-Reply-To: <165756.rc836444523@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev> <165756.rc836444523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#discussion_r836504978
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ryujinx/updater.sh b/pkgs/applications/emulators/ryujinx/updater.sh
> @@ -1,33 +1,60 @@
>  #! /usr/bin/env nix-shell
> -#! nix-shell -i bash -p coreutils gnused curl common-updater-scripts nuget-to-nix nix-prefetch-git jq dotnet-sdk_6
> +#! nix-shell -I nixpkgs=./. -i bash -p coreutils gnused curl common-updater-scripts nuget-to-nix nix-prefetch-git jq dotnet-sdk_6

if I don't put `-I nixpkgs=./.`the maintainers update script seems to get upset

`nix-shell ./maintainers/scripts/update.nix --argstr package ryujinx`

The `cd` on line 4 handles the relative bits


```
λ git diff
λ nix-shell ./maintainers/scripts/update.nix --argstr package ryujinx

Going to be running update for following packages:
 - ryujinx-1.1.84

Press Enter key to continue...

Running update for:
 - ryujinx-1.1.84: UPDATING ...
 - ryujinx-1.1.84: DONE.

Packages updated!
λ git diff | head
diff --git a/pkgs/applications/emulators/ryujinx/default.nix b/pkgs/applications/emulators/ryujinx/default.nix
index 6a0192d95b1..5de05f3df3e 100644
--- a/pkgs/applications/emulators/ryujinx/default.nix
+++ b/pkgs/applications/emulators/ryujinx/default.nix
@@ -17,13 +17,13 @@

 buildDotnetModule rec {
   pname = "ryujinx";
-  version = "1.1.84"; # Based off of the official github actions builds: https://github.com/Ryujinx/Ryujinx/actions/workflows/release.yml
+  version = "1.1.85"; # Based off of the official github actions builds: https://github.com/Ryujinx/Ryujinx/actions/workflows/release.yml
λ git diff ./pkgs/applications/emulators/ryujinx/deps.nix | head

```

AFAIK r-ryantm uses the maintainer script to call the update scripts (via the passthru.updateScript)
