From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 28 Sep 2022 19:53:22 +0000
Message-ID: <192285.rc982805640@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.6658dfbefbf4@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.6658dfbefbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r982805640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    nodePackages.svgo
> +  ];
> +
> +  # Build scripts assume to be used within a Git repository checkout
> +  patchPhase = ''
> +    sed -E -i \
> +      -e '/^let commitHash =/,/;$/clet commitHash = "${builtins.substring 0 7 src.rev}";' \
> +      build/webpack.prod.conf.js

```suggestion
  postPatch = ''
    # Build scripts assume to be used within a Git repository checkout
    sed -E -i build/webpack.prod.conf.js \
      -e '/^let commitHash =/,/;$/clet commitHash = "${builtins.substring 0 7 src.rev}";'
```
