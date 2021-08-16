From: "mschuwalow" <mschuwalow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: update version + bugfixes
Date: Mon, 16 Aug 2021 20:39:26 +0000
Message-ID: <134289.rc689844011@nixpkgs.nixlore.dev>
In-Reply-To: <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
References: <134289@nixpkgs.nixlore.dev> <134289.patch.cb41c9c23e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134289#discussion_r689844011
X-GitHub-Login: mschuwalow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -64,6 +69,8 @@ python3Packages.buildPythonApplication rec {
>      substituteInPlace src/runner.py \
>        --replace " {runner}" " ${steam-run-native}/bin/steam-run {runner}" \
>        --replace " {dxvk_setup}" " ${steam-run-native}/bin/steam-run {dxvk_setup}"
> +      substituteInPlace src/runner_utilities.py \
> +        --replace " {runner}" " ${steam-run-native}/bin/steam-run {runner}" \

```suggestion
      --replace " {runner}" " ${steam-run}/bin/steam-run {runner}" \
      --replace " {dxvk_setup}" " ${steam-run}/bin/steam-run {dxvk_setup}"
      substituteInPlace src/runner_utilities.py \
        --replace " {runner}" " ${steam-run}/bin/steam-run {runner}" \
```
