From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ianny: init at 1.0.0beta.1
Date: Sat, 27 Jan 2024 13:23:22 +0000
Message-ID: <256173.rc1468467501@nixpkgs.nixlore.dev>
In-Reply-To: <256173.patch.b87f47a25c1c@nixpkgs.nixlore.dev>
References: <256173@nixpkgs.nixlore.dev> <256173.patch.b87f47a25c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256173#discussion_r1468467501
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ia/ianny/package.nix b/pkgs/by-name/ia/ianny/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    substituteInPlace src/main.rs \
> +      --replace '/usr/share/locale' $out/share/locale
> +  '';
> +
> +  preFixup = ''
> +    mkdir -p $out/etc/xdg/autostart
> +    mkdir -p $out/usr/share/local
> +    cp io.github.zefr0x.ianny.desktop $out/etc/xdg/autostart

Are you copying the file `io.github.zefr0x.ianny.desktop` to the file `$out/etc/xdg/autostart` or are you copying the file `io.github.zefr0x.ianny.desktop` in the directory `$out/etc/xdg/autostart` ? It's a bit confusing.

To avoid that, I usually add a trailing `/` at the end, as such:

```suggestion
    cp io.github.zefr0x.ianny.desktop $out/etc/xdg/autostart/
```
