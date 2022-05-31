From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sunpaper: init at unstable-2022-04-01
Date: Tue, 31 May 2022 11:13:21 +0000
Message-ID: <174156.rc885509134@nixpkgs.nixlore.dev>
In-Reply-To: <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
References: <174156@nixpkgs.nixlore.dev> <174156.patch.5b898eb8dead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174156#discussion_r885509134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/sunpaper/default.nix b/pkgs/tools/X11/sunpaper/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +      --replace "sunwait" "${sunwait}/bin/sunwait" \
> +      --replace "setwallpaper" "${wallutils}/bin/setwallpaper"
> +    '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mkdir -p "$out/images"
> +    mkdir -p "$TMPDIR/.sunpapercache"

```suggestion
    mkdir -p "$out/bin" "$out/images"
```
TMPDIR does not get carried over. Also we do not want to use /images but something like /share/sunpaper or similar.
