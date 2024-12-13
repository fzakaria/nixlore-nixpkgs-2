From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] remote-utilities-viewer: init at 1.0.12.b12
Date: Fri, 13 Dec 2024 19:08:23 +0000
Message-ID: <227157.rc1884370668@nixpkgs.nixlore.dev>
In-Reply-To: <227157.patch.93c5c1207b35@nixpkgs.nixlore.dev>
References: <227157@nixpkgs.nixlore.dev> <227157.patch.93c5c1207b35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227157#discussion_r1884370668
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix b/pkgs/applications/networking/remote/remote-utilities-viewer/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    mkdir -p $out/bin/
> +    mv usr/share $out
> +    mv usr/bin $out
> +    rmdir usr
> +    # fix the path in the desktop file
> +    substituteInPlace \
> +      $out/share/applications/r-viewer.desktop \
> +      --replace /usr/ $out/

Please use:

```suggestion
      --replace-fail /usr/ $out/
```
