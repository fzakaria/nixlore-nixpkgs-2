From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deepin(artwork): init at 20.8
Date: Fri, 27 Jan 2023 13:35:18 +0000
Message-ID: <212905.rc1088968043@nixpkgs.nixlore.dev>
In-Reply-To: <212905.patch.a9156a9c2192@nixpkgs.nixlore.dev>
References: <212905@nixpkgs.nixlore.dev> <212905.patch.a9156a9c2192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212905#discussion_r1088968043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/artwork/dde-account-faces/default.nix b/pkgs/desktops/deepin/artwork/dde-account-faces/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  # It should be installed to /var，but this can't be done directly on nixos, so move to $out/share
> +  # we need patch dde-control-center / dde-daemon also
> +  makeFlags = [
> +    "DESTDIR=$(out)/share"
> +    "PREFIX=/"
> +  ];

I would just use

```suggestion
  makeFlags = [
    # Package uses incorrect variable name (instead of standard localstatedir).
    "PREFIX=${placeholder "out"}/var"
  ];
```

and then map it to `/var` in the NixOS module using `systemd.tmpfiles`.
