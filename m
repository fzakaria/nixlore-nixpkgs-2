From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Mon, 28 Feb 2022 12:25:25 +0000
Message-ID: <157304.rc815843038@nixpkgs.nixlore.dev>
In-Reply-To: <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.patch.bee69bbc15aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r815843038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    # an empty screen. Therefore it will be unzipped in a non-typical
> +    # folder and symlinked.
> +    unzip $src -d $out/opt/pinegrow
> +    substituteInPlace $out/opt/pinegrow/Pinegrow.desktop \
> +      --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/Pinegrow"'
> +    mv $out/opt/pinegrow/Pinegrow.desktop $out/share/applications/Pinegrow.desktop
> +    ln -s $out/opt/pinegrow/PinegrowLibrary $out/bin/Pinegrow
> +    runHook postInstall

```suggestion
    ln -s $out/opt/pinegrow/PinegrowLibrary $out/bin/Pinegrow

    runHook postInstall
```
