From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Tue, 03 Oct 2023 18:21:13 +0000
Message-ID: <256173.rc1344538885@nixpkgs.nixlore.dev>
In-Reply-To: <256173@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1344538885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ianny/default.nix b/pkgs/applications/misc/ianny/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace src/main.rs --replace '@out@' $out
> +  '';
> +
> +  preFixup = ''
> +    mkdir -p $out/etc/xdg/autostart
> +    mkdir -p $out/usr/share/local
> +    cp ${src}/io.github.zefr0x.ianny.desktop $out/etc/xdg/autostart

```suggestion
    cp io.github.zefr0x.ianny.desktop $out/etc/xdg/autostart
```
please use the relative path
