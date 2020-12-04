From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: init at 0.7.9
Date: Fri, 04 Dec 2020 08:10:32 +0000
Message-ID: <103207.rc535910354@nixpkgs.nixlore.dev>
In-Reply-To: <103207.rc534151127@nixpkgs.nixlore.dev>
References: <103207@nixpkgs.nixlore.dev> <103207.rc534151127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103207#discussion_r535910354
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/keyboardio/${pname}/releases/download/${pname}-${version}/${pname}-${version}.AppImage";
> +    sha256 = "12w4vv7dwfpvxpc8kpfas90y7yy8mb8dj2096z3vw1bli5lrn3zi";
> +  };
> +
> +  multiPkgs = null;
> +  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [

Setting `multiPkgs = null` for `appimageTools.wrapType2` disables multilib packages (this is a pure 64-bit package).  `appimageTools.defaultFhsEnvArgs.multiPkgs` holds the list of packages required for an AppImage, which would normally be pulled in by `multiPkgs`, though, and now need to be explicitly pulled in as non-multilib packages.

This is a quite common construct in `nixpkgs` for AppImages (I admit to not having thought this up myself ;)
