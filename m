From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker: init at 1.22.1226
Date: Mon, 02 Jan 2023 16:23:35 +0000
Message-ID: <205172.rc1060118544@nixpkgs.nixlore.dev>
In-Reply-To: <205172.patch.97c990547782@nixpkgs.nixlore.dev>
References: <205172@nixpkgs.nixlore.dev> <205172.patch.97c990547782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205172#discussion_r1060118544
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gridtracker/default.nix b/pkgs/applications/radio/gridtracker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    make DESTDIR=$out NO_DIST_INSTALL=1 install
> +    substituteInPlace $out/usr/bin/gridtracker \
> +        --replace "exec nw" "exec ${nwjs}/bin/nw" \
> +        --replace "/usr/share/gridtracker" "$out/usr/share/gridtracker"
> +    mkdir -p $out/bin
> +    ln -s $out/usr/bin/gridtracker $out/bin/gridtracker
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace Makefile \
      --replace '$(DESTDIR)/usr/' '$(DESTDIR)/'
    substituteInPlace gridtracker.sh \
      --replace "exec nw" "exec ${nwjs}/bin/nw" \
      --replace "/usr/share/gridtracker" "$out/share/gridtracker"
    substituteInPlace gridtracker.desktop \
      --replace "/usr/share/gridtracker/gridview.png" "$out/share/gridtracker/gridview.png"
  '';

  makeFlags = [ "DESTDIR=$(out)" "NO_DIST_INSTALL=1" ];
```
