From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iotop-c: add new package
Date: Sat, 12 Jun 2021 20:02:01 +0000
Message-ID: <126697.rc650430758@nixpkgs.nixlore.dev>
In-Reply-To: <126697.patch.34ee46760f1c@nixpkgs.nixlore.dev>
References: <126697@nixpkgs.nixlore.dev> <126697.patch.34ee46760f1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126697#discussion_r650430758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iotop-c/default.nix b/pkgs/os-specific/linux/iotop-c/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  buildInputs = [ ncurses pkg-config ];
> +  buildPhase = "make DESTDIR=$out";
> +  installPhase = ''
> +    make install DESTDIR=$out
> +    ln -s $out/usr/sbin $out/bin
> +    mv $out/usr/sbin/iotop $out/usr/sbin/${pname}
> +  '';

```suggestion
  installFlags = [ "DESTDIR=$out" ];

  postInstall = ''
    mv $out/usr/sbin/iotop $out/bin/iotop-c
  '';
```

nixpkgs usually do not use sbin or usr directories.
