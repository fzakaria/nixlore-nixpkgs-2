From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:35:15 +0000
Message-ID: <147486.rc757501222@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757501222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    src = fetchurl {
> +      # It's version 7.4.0 but the version string in the URL is "ver740", hence replaceStrings
> +      url = "https://www.mrc-lmb.cam.ac.uk/${name}/${name}/ver${builtins.replaceStrings ["."] [""] version}/pre-built/${name}-linux-64-noX11.zip";
> +      sha256 = "1rqh3nprxfmnyihllw31nb8i3wfhybmsic6y7z6wn4rafyv3w4fk";
> +    };
> +
> +    phases = [ "unpackPhase" "installPhase" ];
> +

```suggestion
```
Please disabled phases with dont like ``dontBuild = true;``.
