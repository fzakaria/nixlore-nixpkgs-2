From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xborders: init at 3.4
Date: Wed, 22 Feb 2023 02:50:23 +0000
Message-ID: <217402.rc1113772058@nixpkgs.nixlore.dev>
In-Reply-To: <217402.rc1113733620@nixpkgs.nixlore.dev>
References: <217402@nixpkgs.nixlore.dev> <217402.rc1113733620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217402#discussion_r1113772058
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/xborders/default.nix b/pkgs/applications/window-managers/xborders/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +  buildInputs = [ libwnck gtk3 libnotify ];
> +  nativeBuildInputs = [ wrapGAppsHook gobject-introspection ];
> +  propagatedBuildInputs = [ pycairo requests pygobject3 ];
> +  preBuild = ''
> +    sed '52,58!d' ${pname}
> +    sed -i '51 a\    return ${version}' ${pname}
> +    cat >setup.py <<'EOF'

https://github.com/deter0/xborder/pull/55
