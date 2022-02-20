From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Sun, 20 Feb 2022 16:54:45 +0000
Message-ID: <157304.rc810654425@nixpkgs.nixlore.dev>
In-Reply-To: <157304.rc809873693@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.rc809873693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r810654425
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/bin
> +    unzip $src -d $out
> +    substituteInPlace $out/Pinegrow.desktop \
> +      --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/Pinegrow"'
> +    mv $out/Pinegrow.desktop $out/share/applications/Pinegrow.desktop
> +    ln -s $out/PinegrowLibrary $out/bin/Pinegrow

> I could obviously move everything under $out/lib as well and symlink the $out/bin/PinegrowLibrary to that location. I don't think that makes any sense, though.

It does make sense because we do not want to have `$out/PinegrowLibrary` which translates to `/PinegrowLibrary`.
