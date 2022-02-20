From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinegrow: init at 6.3
Date: Sun, 20 Feb 2022 10:49:53 +0000
Message-ID: <157304.rc810606029@nixpkgs.nixlore.dev>
In-Reply-To: <157304.rc809873693@nixpkgs.nixlore.dev>
References: <157304@nixpkgs.nixlore.dev> <157304.rc809873693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157304#discussion_r810606029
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

I played a little bit more with it:

- The `/lib` folder already exists and is home to some libraries for pinegrow. WrapProgram successfully patches the ELF to link to those. So those aren't the problem. 
- `PinegrowLibrary` hardcodes the path to the other binaries, locales and resource files relative to its own location. This means I either move everything below the `PinegrowLibrary` in the directory structure in `$out/bin` or I symlink only the binary to `$out/bin`. I could obviously move everything under `$out/lib`as well and symlink the `$out/bin/PinegrowLibrary` to that location. I don't think that makes any sense, though. 
- Writing a wrapper script to cd to some other directory won't be possible, since the paths are hardcoded within the ELF binary itself. 

Did you mean something else by creating a wrapper? Because otherwise the simplest and cleanest solution would be, to just symlink the binary and to not clutter the `$out/bin` directory.
