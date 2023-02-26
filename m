From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xcrysden: 1.6.2
Date: Sun, 26 Feb 2023 05:10:26 +0000
Message-ID: <218239.rc1118020745@nixpkgs.nixlore.dev>
In-Reply-To: <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev> <218239.patch.8bed881cb17e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239#discussion_r1118020745
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    tcl
> +    tk.dev
> +    togl
> +    xorg.libXmu
> +  ];
> +
> +  configurePhase = ''
> +    cp ${bwidget.src} external/src/${bwidget.tgz}

Maybe you could add a comment here that the `bwidget` source code is actually required by the xcrysden build system?  (That is to say, it is not used as just a dependency, but the actual source code is required)
