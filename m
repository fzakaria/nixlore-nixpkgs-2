From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wipefreespace: init at 2.5
Date: Tue, 05 Jul 2022 12:06:52 +0000
Message-ID: <180132.rc913720792@nixpkgs.nixlore.dev>
In-Reply-To: <180132.patch.9573c61a7ce2@nixpkgs.nixlore.dev>
References: <180132@nixpkgs.nixlore.dev> <180132.patch.9573c61a7ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180132#discussion_r913720792
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/wipefreespace/default.nix b/pkgs/tools/filesystems/wipefreespace/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    texinfo
> +  ];
> +
> +  meta = with lib; {
> +    description = "A program which will securely wipe the free space";
> +    homepage = "https://wipefreespace.sourceforge.io";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.all;

It currently doesn't evaluate on Darwin because multiple dependencies (`xfsprogs`, `reiserfsprogs`, `reiser4progs`, `jfsutils` and the missing `libaal`) are not supported. Even with all of them commented out, building fails:
![Bildschirmfoto von 2022-07-05 13-56-07](https://user-images.githubusercontent.com/23431373/177321961-988a89f5-153f-403a-a88e-cd0899d4305d.png)

There is this ~6 years old bug report about Darwin compatibility which also encountered "lots of errors" while compiling: https://sourceforge.net/p/wipefreespace/bugs/5/

Additionally the homepage, while not outright saying that it's Linux-only, only lists Linux distros & OpenBSD in its compatibility section.
![Bildschirmfoto von 2022-07-05 13-55-50](https://user-images.githubusercontent.com/23431373/177322179-eff60cb4-8096-4e2e-bb0a-f4bc54716816.png)

I think marking this as Linux-only (or `linux ++ openbsd`, but I don't know in what state Nixpkgs on OpenBSD is) makes sense for now.
```suggestion
    platforms = platforms.linux;
```
