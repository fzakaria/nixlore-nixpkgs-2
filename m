From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vieb: 9.5.1 -> 9.6.0
Date: Thu, 23 Feb 2023 17:02:24 +0000
Message-ID: <217873.rc1115994129@nixpkgs.nixlore.dev>
In-Reply-To: <217873.rc1115991854@nixpkgs.nixlore.dev>
References: <217873@nixpkgs.nixlore.dev> <217873.rc1115991854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217873#discussion_r1115994129
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
> @@ -1,23 +1,26 @@
> [...]
> -  yarnFlags = [ "--production" ];
> +  postPatch = ''
> +    sed -i '/"electron"/d' package.json
> +  '';
> +
> +  npmDepsHash = "sha256-IOlYip1AXsqsjRD/5Cd/E+hsT3ZbXP7qSHfCDzESisc=";
> +  dontNpmBuild = true;
> +  npmFlags = [ "--verbose" ];

Saw that, then lost track of it. Will remove.
