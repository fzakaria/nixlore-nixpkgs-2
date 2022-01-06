From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popsicle: init at unstable-2021-12-20
Date: Thu, 06 Jan 2022 00:37:19 +0000
Message-ID: <152856.rc779226790@nixpkgs.nixlore.dev>
In-Reply-To: <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
References: <152856@nixpkgs.nixlore.dev> <152856.patch.d2e6d89ba704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152856#discussion_r779226790
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/popsicle/default.nix b/pkgs/tools/misc/popsicle/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    "PREFIX=${placeholder "out"}"
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  postInstall = ''
> +    mv $out/usr/local/* $out
> +    rmdir $out/usr
> +  '';

My bad 😅, this does not work...
```suggestion
  postInstall = ''
    # install man page, icon, etc...
    mv $out/usr/local/* $out
    rm -rf $out/usr
  '';
```
