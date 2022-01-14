From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprine-bin: init at 2.55.2
Date: Fri, 14 Jan 2022 20:13:49 +0000
Message-ID: <108400.rc785144347@nixpkgs.nixlore.dev>
In-Reply-To: <108400.patch.00c7a8ee424c@nixpkgs.nixlore.dev>
References: <108400@nixpkgs.nixlore.dev> <108400.patch.00c7a8ee424c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108400#discussion_r785144347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix b/pkgs/applications/networking/instant-messengers/caprine-bin/build-from-appimage.nix
> @@ -0,0 +1,54 @@
> [...]
> +    cp ${extracted}/caprine.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/caprine.desktop \
> +        --replace AppRun ${nameExecutable}
> +  '';
> +
> +  meta = metaCommon // {
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = nameExecutable;

```suggestion
    mv $out/bin/{${name},${pname}}

    mkdir -p $out/share
    "${xorg.lndir}/bin/lndir" -silent "${extracted}/usr/share" "$out/share"
    ln -s ${extracted}/caprine.png $out/share/icons/caprine.png
    mkdir $out/share/applications
    cp ${extracted}/caprine.desktop $out/share/applications/
    substituteInPlace $out/share/applications/caprine.desktop \
        --replace AppRun ${pname}
  '';

  meta = metaCommon // {
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
```
