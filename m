From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Mon, 10 Jul 2023 14:25:07 +0000
Message-ID: <242534.rc1258350326@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1257572950@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1257572950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1258350326
X-GitHub-Login: AkechiShiro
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

Why not about all three booleans ? or just `dontPatchELF` ? 
- dontBuild : the source here is already prebuilt as a binary
- dontUnpack : I'm not sure, what this options does exactly

I didn't make these choices, but the previous PR, was done so that way maybe because it'd be easier, I can understand that this isn't the proper way to do it, and can give a try on making this more according to what is standard/recommended.
