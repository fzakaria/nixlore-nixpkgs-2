From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Mon, 21 Feb 2022 20:55:05 +0000
Message-ID: <157304.rc811423730@nixpkgs.nixlore.dev>
In-Reply-To: <157304.rc809873693@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.rc809873693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r811423730
X-GitHub-Login: gador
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

ah, I see.
Unfortunately, Pinegrow starts with an empty page in the nw.js screen, when moved to `$out/lib` subfolder. Ironically, it works flawlessly when moved to an arbitrary directory != bin, != lib != libexec. 
For example:
```
unzip $src -d $out/test
substituteInPlace $out/test/Pinegrow.desktop \
      --replace 'Exec=sh -c "$(dirname %k)/PinegrowLibrary"' 'Exec=sh -c "$out/bin/Pinegrow"'
mv $out/test/Pinegrow.desktop $out/share/applications/Pinegrow.desktop
ln -s $out/test/PinegrowLibrary $out/bin/Pinegrow
runHook postInstall
```
works w/o problems. When I try the same with (e.g.) `$out/lib` or `$out/libexec` or a subfolder within, Pinegrow doesn't start up correctly.

Any idea, why? Or where I should move the files?
