From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] armcord: init at 3.0.7
Date: Tue, 16 Aug 2022 13:41:58 +0000
Message-ID: <185749.rc946794736@nixpkgs.nixlore.dev>
In-Reply-To: <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
References: <185749@nixpkgs.nixlore.dev> <185749.patch.7768df2d2ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185749#discussion_r946794736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    # Wrap the startup command
> +    makeWrapper $out/opt/ArmCord/armcord $out/bin/armcord \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
> +      --prefix PATH : ${lib.makeBinPath [xdg-utils]} \
> +      "''${gappsWrapperArgs[@]}"
> +
> +    # Fix desktop link
> +    substituteInPlace $out/share/applications/${pname}.desktop \

```suggestion
    substituteInPlace $out/share/applications/armcord.desktop \
```
