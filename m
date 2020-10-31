From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sat, 31 Oct 2020 20:13:18 +0000
Message-ID: <102265.rc515534701@nixpkgs.nixlore.dev>
In-Reply-To: <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.patch.66229110d15e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515534701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    gnome2.libglade
> +    ];
> +
> +  NIX_CFLAGS_COMPILE = "-isystem ${lib.getDev gnome2.libglade}/include/libglade-2.0";
> +
> +  installPhase = ''
> +    mkdir -p $out/bin/
> +    mv TimeKeeper/TimeKeeper $out/bin/timekeeper

```suggestion
    install -Dm755 TimeKeeper/TimeKeeper $out/bin/timekeeper
```
