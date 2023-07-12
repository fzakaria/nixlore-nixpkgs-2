From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Wed, 12 Jul 2023 18:58:51 +0000
Message-ID: <242534.rc1261608157@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1257572950@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1257572950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1261608157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    gtk3 # needed for GSETTINGS_SCHEMAS_PATH
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper unzip ];
> +
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontPatchELF = true;

The phases should not be disabled unless they cause issues. If buildPhase is a no-op then leaving it enabled is preferred. unpackPhase/dontUnpack unpacks the downloaded source from src.
