From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Wed, 28 Sep 2022 20:17:35 +0000
Message-ID: <163583.rc982824279@nixpkgs.nixlore.dev>
In-Reply-To: <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev> <163583.patch.2478ff5e2810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#discussion_r982824279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/funkin/default.nix b/pkgs/games/funkin/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +    done
> +    wrapProgram $out/lib/funkin/Funkin \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
> +      --run "cd $out/lib/funkin"
> +    ln -s $out/{lib/funkin,bin}/Funkin
> +    # desktop file
> +    mkdir -p $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications

```suggestion
```
Use copyDesktopItems instead.
