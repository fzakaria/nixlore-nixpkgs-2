From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xsettingsd: 1.0.0 -> 1.0.2
Date: Wed, 10 Feb 2021 09:31:44 +0000
Message-ID: <112609.rc573573901@nixpkgs.nixlore.dev>
In-Reply-To: <112609.patch.bedff82e78b6@nixpkgs.nixlore.dev>
References: <112609@nixpkgs.nixlore.dev> <112609.patch.bedff82e78b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112609#discussion_r573573901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xsettingsd/default.nix b/pkgs/tools/X11/xsettingsd/default.nix
> @@ -1,38 +1,31 @@
> [...]
> -  '';
> -
> -  installPhase = ''
> -    install -D -t "$out"/bin xsettingsd dump_xsettings
> -    install -D -t "$out"/usr/share/man/man1 xsettingsd.1 dump_xsettings.1
> +  # we end up with symlinked unit files if we don't move them around ourselves
> +  postFixup = ''
> +    rm -rf $out/lib/systemd

```suggestion
    rm -r $out/lib/systemd
```
