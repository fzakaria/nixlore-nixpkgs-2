From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junction: init at 1.5.0
Date: Sun, 03 Jul 2022 12:02:06 +0000
Message-ID: <180000.rc912476297@nixpkgs.nixlore.dev>
In-Reply-To: <180000.patch.7a084f4285d6@nixpkgs.nixlore.dev>
References: <180000@nixpkgs.nixlore.dev> <180000.patch.7a084f4285d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180000#discussion_r912476297
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/junction/default.nix b/pkgs/applications/misc/junction/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    gtk4
> +    libadwaita
> +    libportal-gtk4
> +  ];
> +
> +  postInstall = ''
> +    # autoPatchShebangs does not like "/usr/bin/env -S gjs"
> +    sed -i 's/usr\/bin\/env -S gjs/\/usr\/bin\/gjs/' $out/bin/re.sonny.Junction

When using a string with multiple `/`, sed allows using a different separator:

```suggestion
    sed -i 's@/usr/bin/env -S gjs@/usr/bin/gjs@' $out/bin/re.sonny.Junction
```

Even better, you can use `substituteInPlace`:

```suggestion
    substituteInPlace $out/bin/re.sonny.Junction --replace "usr/bin/env -S gjs" "/usr/bin/gjs"
```
