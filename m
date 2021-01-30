From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orchis: init at 2021-01-22
Date: Sat, 30 Jan 2021 20:23:48 +0000
Message-ID: <111347.rc567310252@nixpkgs.nixlore.dev>
In-Reply-To: <111347.rc567309428@nixpkgs.nixlore.dev>
References: <111347@nixpkgs.nixlore.dev> <111347.rc567309428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111347#discussion_r567310252
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/orchis/default.nix b/pkgs/data/themes/orchis/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  preInstall = "mkdir -p $out/share/themes";
> +  installPhase = "bash install.sh -d $out/share/themes" + lib.optionalString (accentColor != "blue") " -t ${accentColor}";

I think yes. The default is "blue" and the script works the same whether there's `-t blue` present or not.
Edit: it seems the default attribute should be "default". Changing that.
