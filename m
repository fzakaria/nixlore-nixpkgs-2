From: "hjones2199" <hjones2199@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 02:31:17 +0000
Message-ID: <119281.rc612084961@nixpkgs.nixlore.dev>
In-Reply-To: <119281.patch.6a6d2df62ae6@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev> <119281.patch.6a6d2df62ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#discussion_r612084961
X-GitHub-Login: hjones2199
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ln -s $LBRY_PATH/lbry.png $out/share/icons/hicolor/256x256/lbry.png
> +    ln -s $LBRY_PATH/lbry.desktop $out/share/applications/lbry.desktop
> +    substituteInPlace $LBRY_PATH/lbry.desktop \
> +      --replace AppRun $out/bin/lbry
> +
> +    runHook postInstall
> +  '';
> +}

```suggestion

  meta = with lib; {
    homepage = "https://lbry.com/";
    description = "A graphical browser for the decentralized content marketplace provided by the LBRY protocol";
    license = licenses.mit;
    maintainers = with maintainers; [ enderger ];
    platforms = [ "x86_64-linux" ];
  };
}
```
You need a meta section, and you probably want to set yourself as maintainer.
