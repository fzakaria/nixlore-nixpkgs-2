From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-stage-control: 1.18.3 -> 1.20.0
Date: Thu, 17 Nov 2022 22:50:15 +0000
Message-ID: <200554.rc1025813691@nixpkgs.nixlore.dev>
In-Reply-To: <200554.patch.8819f6338b66@nixpkgs.nixlore.dev>
References: <200554@nixpkgs.nixlore.dev> <200554.patch.8819f6338b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200554#discussion_r1025813691
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
> @@ -1,29 +1,26 @@
> [...]
> +    hash = "sha256-XgwlRdwUSl4gIRKqk6BnMAKarVvp291zk8vmNkuRWKo=";
>    };
>  
> -  strictDeps = true;
> +  patches = [
> +    # Use generated package-lock.json since upstream does not provide one in releases
> +    ./package-lock.json.patch
> +  ];

```suggestion
  postPatch = ''
    # Use generated package-lock.json since upstream does not provide one in releases
    ln -s ${./package-lock.json} package.json
  '';
```
we don't need to wrap the file in a patch
