From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 02:38:25 +0000
Message-ID: <217402.rc1113766533@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113733242@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113733242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113766533
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-Q2WWXekUL/OOr/OBqJOZbAHaWURbP+coBVp206uPSNY=";
> +  };
> +  buildInputs = [ libwnck gtk3 libnotify ];
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
> +  propagatedBuildInputs = [ pycairo requests pygobject3 ];
> +  preBuild = ''
> +    sed '52,58!d' ${pname}
> +    sed -i '51 a\    return ${version}' ${pname}

Well, the first obvious problem is it is strongly depends on the position of the code.
If by any reason the upstream modifies the lines, your sed script will destroy the file without warning.

Change this to an explicit `.diff` file instead.
