From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clock-override: add patch to support gnome 40
Date: Mon, 18 Oct 2021 07:44:13 +0000
Message-ID: <141507.rc730649565@nixpkgs.nixlore.dev>
In-Reply-To: <141507.patch.95206ab483a7@nixpkgs.nixlore.dev>
References: <141507@nixpkgs.nixlore.dev> <141507.patch.95206ab483a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141507#discussion_r730649565
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/clock-override/default.nix b/pkgs/desktops/gnome/extensions/clock-override/default.nix
> @@ -35,6 +38,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      maintainers = with maintainers; [ rhoriguchi ];
>      homepage = "https://github.com/stuartlangridge/gnome-shell-clock-override";
> -    broken = versionOlder gnome.gnome-shell.version "3.18";
> +    broken = versionOlder gnome.gnome-shell.version "3.18" && versionOlder "40" gnome.gnome-shell.version;

```suggestion
    broken = versionOlder gnome.gnome-shell.version "3.40" && versionOlder "40" gnome.gnome-shell.version;
```
Maybe even only `versionOlder "40" gnome.gnome-shell.version` should be enough, since `3.x` < `40`.
