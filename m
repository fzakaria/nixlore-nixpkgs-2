From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vpuppr: init at 0.9.0
Date: Fri, 19 May 2023 19:04:02 +0000
Message-ID: <229281.rc1199284599@nixpkgs.nixlore.dev>
In-Reply-To: <229281.rc1199170502@nixpkgs.nixlore.dev>
References: <229281@nixpkgs.nixlore.dev> <229281.rc1199170502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229281#discussion_r1199284599
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vpuppr-bin/default.nix b/pkgs/applications/graphics/vpuppr-bin/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    cp vpuppr.pck $out/share/vpuppr/
> +    install -Dm555 vpuppr.x86_64 $out/share/vpuppr/vpuppr.x86_64
> +
> +    mkdir -p $out/bin
> +    ln -s $out/share/vpuppr/vpuppr.x86_64 $out/bin/vpuppr
> +
> +    wrapProgram $out/bin/vpuppr \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}"

I have attempted to get this to work with patchelf/autoPatchelfHook - as per https://github.com/NixOS/nixpkgs/blob/7a7b0862dbe772582eb3e41c85430faf206fb606/pkgs/games/oh-my-git/default.nix#L107-L111

Unfortunately this doesn't appear to work - it looks like it's loading libraries at runtime and despite doing the equivalent of oh-my-git the program is still unable to find libudev.so.1.
