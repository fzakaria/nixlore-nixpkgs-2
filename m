From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdfstudio: init at 2021.1.1
Date: Sun, 19 Dec 2021 20:25:01 +0000
Message-ID: <151287.rc771996538@nixpkgs.nixlore.dev>
In-Reply-To: <151287.rc771966603@nixpkgs.nixlore.dev>
References: <151287@nixpkgs.nixlore.dev> <151287.rc771966603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151287#discussion_r771996538
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pdfstudio/default.nix b/pkgs/applications/misc/pdfstudio/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  '';
> +
> +  # We need to run pdfstudio once. This will unpack some jre.pack files in jre/lib.
> +  # We want to do this after autoPatchelfHook, so we'll do this in preInstallCheck.
> +  # Alternatively, we can patchelf manually, using this (e.g., in the fixup phase):
> +  # find $out/share/${pname}${year}/jre/bin -type f -executable -exec patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) {} \;
> +  doInstallCheck = true;
> +  preInstallCheck = ''

I just looked at the sources of `autoPatchelfHook` it hooks itself into the `postFixup` phase and that seem occur just before the definition of the `postFixup` code in the derivation. However, in your comment you mention that you only need replace to replace the interpreter/dynamic linker. I think it would be cleaner here to use manual `patchelf` instread e.g. in the `preFixup` than using `autoPatchelf` here, since `autoPatchelfIgnoreMissingDeps` is to true here.
