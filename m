From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Tue, 02 Aug 2022 06:40:48 +0000
Message-ID: <184625.rc935170557@nixpkgs.nixlore.dev>
In-Reply-To: <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r935170557
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -1,44 +1,52 @@
> [...]
> -    install -Dm755 build/iaito $out/bin/iaito
> -    install -Dm644 $src/src/org.radare.iaito.appdata.xml $out/share/metainfo/org.radare.iaito.appdata.xml
> -    install -Dm644 $src/src/org.radare.iaito.desktop $out/share/applications/org.radare.iaito.desktop
> -    install -Dm644 $src/src/img/iaito-o.svg $out/share/pixmaps/iaito-o.svg
> +    install -m755 -Dt $out/bin iaito
> +    install -m644 -Dt $out/share/applications $src/src/org.radare.iaito.desktop
> +    install -m644 -Dt $out/share/pixmaps $src/src/img/iaito-o.svg
> +    install -m644 -Dt $out/share/metainfo $src/src/org.radare.iaito.appdata.xml

Is there a reason the order of these invocations were changed? (Seems like it would be easier to just copy and paste the args on the same line they were on.) The diff *may* be cleaner if they were in the same order they were in, but I'm not sure. This *really* doesn't matter, just something I noticed and figured I'd mention it.
