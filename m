From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Wed, 19 May 2021 07:59:47 +0000
Message-ID: <123515.rc635002379@nixpkgs.nixlore.dev>
In-Reply-To: <123515.patch.720de418f70a@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev> <123515.patch.720de418f70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#discussion_r635002379
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -2,76 +2,107 @@
> [...]
> -    install -Dm0755 -t $out/share/${pname} {1Password-BrowserSupport,1Password-KeyringHelper}
> +      mkdir -p $out/bin $out/share/1password
> +      cp -a * $out/share/1password
>  
> -    # Desktop file.
> -    install -Dt $out/share/applications resources/${pname}.desktop
> -    substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'

It seems that the output does not have the desktop files and icons in the correct path anymore?

```
$ ls -l result/share/          
total 0
dr-xr-xr-x 1 daniel daniel 850 Jan  1  1970 1password
```

I am at the office, so I can't test on NixOS now, but I'd expect that the icons and desktop item cannot be found, since they are not in their canonical paths.
