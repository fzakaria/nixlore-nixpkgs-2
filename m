From: "mathiascode" <mathiascode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nicotine-plus: 1.4.1 -> 3.0.6
Date: Sat, 08 May 2021 14:29:26 +0000
Message-ID: <110888.rc628757570@nixpkgs.nixlore.dev>
In-Reply-To: <110888.patch.2046783e0cdd@nixpkgs.nixlore.dev>
References: <110888@nixpkgs.nixlore.dev> <110888.patch.2046783e0cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110888#discussion_r628757570
X-GitHub-Login: mathiascode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -1,44 +1,40 @@
> [...]
> -      --replace "paths.append(os.getcwd())" "paths.append('"$out"/doc')"
> -  '';
> +  nativeBuildInputs = [ gettext wrapGAppsHook ];
> +
> +  propagatedBuildInputs = [ gtk3 gdk-pixbuf gobject-introspection ]
> +    ++ (with python3Packages; [
> +      pygobject3
> +      (GeoIP.override { inherit geoip; })

We no longer use the GeoIP dependency in Nicotine+.
