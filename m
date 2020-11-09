From: "herrwiese" <herrwiese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrysalis: init at 0.7.9
Date: Mon, 09 Nov 2020 19:37:31 +0000
Message-ID: <103207.rc520071430@nixpkgs.nixlore.dev>
In-Reply-To: <103207.rc519891546@nixpkgs.nixlore.dev>
References: <103207@nixpkgs.nixlore.dev> <103207.rc519891546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103207#discussion_r520071430
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/chrysalis/default.nix b/pkgs/applications/misc/chrysalis/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  multiPkgs = null;
> +  extraPkgs = p: (appimageTools.defaultFhsEnvArgs.multiPkgs p) ++ [
> +    p.glib
> +  ];
> +
> +  extraInstallCommands = "mv $out/bin/${name} $out/bin/${pname}";

This actually doesn't work, as `appimageTools.wrapType2` isn't a (direct) wrapper around `stdenv.mkDerivation` but `buildFHSUserEnv` which then bails out with unknown arguments (`version`).
