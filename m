From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextflow: init at 21.10.6
Date: Mon, 24 Jan 2022 20:16:18 +0000
Message-ID: <152961.rc791117771@nixpkgs.nixlore.dev>
In-Reply-To: <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
References: <152961@nixpkgs.nixlore.dev> <152961.patch.1fb2d1e78404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152961#discussion_r791117771
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/nextflow/default.nix b/pkgs/development/interpreters/nextflow/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/nextflow-io/nextflow/releases/download/v${version}/nextflow-${version}-all";
> +    sha256 = "0l9hi51vrhvfx3px2pxw7lp4h21n8ks50x4icfk3hbgl2hwf7fvx";
> +  };
> +
> +  nativeBuildInputs = [makeWrapper];
> +  buildInputs = [jre wget which];

For consistency with the rest of nixpkgs:
```suggestion
  nativeBuildInputs = [ makeWrapper ];
  buildInputs = [ jre wget which ];
```
btw, you can automatically do trivial formatting stuff with `nixpkgs-fmt`.
