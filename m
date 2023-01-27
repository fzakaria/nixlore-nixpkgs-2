From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hp-ams: init at 2.8.3
Date: Fri, 27 Jan 2023 23:00:34 +0000
Message-ID: <129423.rc1089529736@nixpkgs.nixlore.dev>
In-Reply-To: <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
References: <129423@nixpkgs.nixlore.dev> <129423.patch.c329de75e267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129423#discussion_r1089529736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hp-ams/default.nix b/pkgs/os-specific/linux/hp-ams/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  dontBuild = true;
> +  dontStrip = true;
> +
> +  nativeBuildInputs = [ autoPatchelfHook dpkg ];
> +
> +  installPhase = ''
> +    mkdir -p $out
> +    dpkg -x $src $out

This should be done in unpackPhase
