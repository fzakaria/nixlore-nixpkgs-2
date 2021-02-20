From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: init at 2.1.1
Date: Sat, 20 Feb 2021 22:43:17 +0000
Message-ID: <113825.rc579718957@nixpkgs.nixlore.dev>
In-Reply-To: <113825.patch.bd370455c85c@nixpkgs.nixlore.dev>
References: <113825@nixpkgs.nixlore.dev> <113825.patch.bd370455c85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113825#discussion_r579718957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  preConfigure = ''
> +    substituteInPlace build-aux/meson/postinstall.py \
> +      --replace "'update-desktop-database'" "'${desktop-file-utils}/bin/update-desktop-database'"
> +    substituteInPlace src/runner.py \
> +      --replace " {runner}" " ${steam-run-native}/bin/steam-run {runner}"
> +    substituteInPlace src/runner.py \
> +      --replace " {dxvk_setup}" " ${steam-run-native}/bin/steam-run {dxvk_setup}"

```suggestion
    substituteInPlace src/runner.py \
      --replace " {runner}" " ${steam-run-native}/bin/steam-run {runner}" \
      --replace " {dxvk_setup}" " ${steam-run-native}/bin/steam-run {dxvk_setup}"
```
