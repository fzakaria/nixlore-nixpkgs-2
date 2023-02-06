From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iptsd: 1.0.0 -> 1.0.1
Date: Mon, 06 Feb 2023 23:59:33 +0000
Message-ID: <215016.rc1098040295@nixpkgs.nixlore.dev>
In-Reply-To: <215016.patch.96b055cbe734@nixpkgs.nixlore.dev>
References: <215016@nixpkgs.nixlore.dev> <215016.patch.96b055cbe734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215016#discussion_r1098040295
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/iptsd/default.nix b/pkgs/applications/misc/iptsd/default.nix
> @@ -45,8 +45,10 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
>      substituteInPlace etc/meson.build \
> -      --replace "install_dir: unitdir" "install_dir: datadir" \
> -      --replace "install_dir: rulesdir" "install_dir: datadir" \
> +      --replace "install_dir: unitdir" "install_dir: '$out/etc/systemd/system'" \
> +      --replace "install_dir: rulesdir" "install_dir: '$out/etc/udev/rules.d'"
> +    substituteInPlace etc/udev/50-ipts.rules \
> +      --replace "/bin/systemd-escape" "${systemd}/bin/systemd-escape"

Should this have been
```suggestion
      --replace "/bin/systemd-escape" "/run/current-system/systemd/bin/systemd-escape"
```
?
