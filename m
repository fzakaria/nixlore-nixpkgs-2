From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mepo: 0.4.2 -> 1.1, init module
Date: Wed, 26 Oct 2022 20:36:48 +0000
Message-ID: <197275.rc1006163845@nixpkgs.nixlore.dev>
In-Reply-To: <197275.patch.e6b777307252@nixpkgs.nixlore.dev>
References: <197275@nixpkgs.nixlore.dev> <197275.patch.e6b777307252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197275#discussion_r1006163845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -54,30 +53,35 @@ in stdenv.mkDerivation rec {
> [...]
> -      fi
> +    substituteInPlace $out/bin/mepo_ui_menu_user_pin_updater.sh\
> +      --replace /usr/libexec/geoclue-2.0 ${geoclue2-with-demo-agent}/libexec/geoclue-2.0
> +    substituteInPlace $out/bin/mepo_ui_central_menu.sh\
> +      --replace "grep mepo_" "grep '^\.mepo_\|^mepo_'"\
> +      --replace " ls " " ls -a " #circumvent wrapping for script detection
> +    for program in $out/bin/* ; do
> +      wrapProgram $program\

```suggestion
    substituteInPlace $out/bin/mepo_ui_menu_user_pin_updater.sh \
      --replace /usr/libexec/geoclue-2.0 ${geoclue2-with-demo-agent}/libexec/geoclue-2.0
    substituteInPlace $out/bin/mepo_ui_central_menu.sh \
      --replace "grep mepo_" "grep '^\.mepo_\|^mepo_'" \
      --replace " ls " " ls -a " #circumvent wrapping for script detection
    for program in $out/bin/* ; do
      wrapProgram $program \
```
