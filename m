From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ardour: add a videoSupport option, harvid: init at 0.8.3, xjadeo: init at 0.8.10
Date: Fri, 19 Mar 2021 17:28:03 +0000
Message-ID: <115121.rc597856615@nixpkgs.nixlore.dev>
In-Reply-To: <115121.patch.070334a512ec@nixpkgs.nixlore.dev>
References: <115121@nixpkgs.nixlore.dev> <115121.patch.070334a512ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115121#discussion_r597856615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -158,6 +163,10 @@ stdenv.mkDerivation rec {
>          "$out/share/icons/hicolor/''${size}x''${size}/apps/ardour6.png"
>      done
>      install -vDm 644 "ardour.1"* -t "$out/share/man/man1"
> +  '' + lib.optionalString videoSupport ''
> +    # `harvid` and `xjadeo` must be accessible in `PATH` for video to work.

```suggestion
    # `harvid` and `xjadeo` must be accessible in $PATH for video to work.
```
