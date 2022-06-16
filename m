From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added adw-gtk3 gtk theme
Date: Thu, 16 Jun 2022 01:22:33 +0000
Message-ID: <177821.rc898611582@nixpkgs.nixlore.dev>
In-Reply-To: <177821.patch.2c0379f774fd@nixpkgs.nixlore.dev>
References: <177821@nixpkgs.nixlore.dev> <177821.patch.2c0379f774fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177821#discussion_r898611582
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/adw-gtk3/default.nix b/pkgs/data/themes/adw-gtk3/default.nix
> @@ -0,0 +1,15 @@
> [...]
> +  name = "adw-gtk3";
> +  src = fetchgit {
> +    url = "https://github.com/lassekongo83/adw-gtk3.git";
> +    rev = "2578cc2570ca000b238376f1370417dc746488a2";
> +    sha256 = "1wv86w9vvrdzppiy5isbd38h6xbs5h5ibjagwxkx0yj3iyvz5qd0";
> +  };
> +
> +  installPhase = ''

Missing `runHook preInstall` and `runHook postInstall`

([Looks like this is a Meson project](https://github.com/lassekongo83/adw-gtk3/blob/main/CONTRIBUTING.md), I think you will need `meson` and `ninja` to properly build and install this)
