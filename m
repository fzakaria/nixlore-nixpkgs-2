From: "gspia" <gspia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sat, 10 Apr 2021 05:02:11 +0000
Message-ID: <115270.rc610997266@nixpkgs.nixlore.dev>
In-Reply-To: <115270.rc608453014@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.rc608453014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r610997266
X-GitHub-Login: gspia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    rm Makefile
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share
> +    cp kitsas $out/bin
> +    cp $src/kitsas.png $out/share
> +    cp $src/kitsas.desktop $out/share

Thanks, I made this change and tried two formatters on this `default.nix` file and included the changes (the `qmakeFlags` on separate lines). Further, I found a typo on the description (the associations word).

To be sure that there is that `applications` directory, I added it into the `mkdir` command above.

I didn't realize at all that the `applications` directory was needed (the icons were "working" in my case when I tried this locally). (I also tried to try the `hammering` but wasn't yet able to see, how to use it.)
