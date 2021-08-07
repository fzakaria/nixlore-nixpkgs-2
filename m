From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] librewolf: init at 90.0.2
Date: Sat, 07 Aug 2021 10:03:38 +0000
Message-ID: <132992.rc684613550@nixpkgs.nixlore.dev>
In-Reply-To: <132992.patch.73089e0bbe67@nixpkgs.nixlore.dev>
References: <132992@nixpkgs.nixlore.dev> <132992.patch.73089e0bbe67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132992#discussion_r684613550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
> @@ -0,0 +1,229 @@
> [...]
> +      n=''${iconname//[^0-9]/}
> +      size=$n"x"$n
> +      install -Dm644 ./palemoon/branding/official/$iconname.png $out/share/icons/hicolor/$size/apps/palemoon.png
> +    done
> +
> +    # Remove unneeded SDK data from installation
> +    # https://forum.palemoon.org/viewtopic.php?f=37&t=26796&p=214676#p214729
> +    rm -rf $out/{include,share/idl,lib/palemoon-devel-${version}}

```suggestion
    rm -r $out/{include,share/idl,lib/palemoon-devel-${version}}
```
