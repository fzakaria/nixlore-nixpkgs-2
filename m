From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sat, 06 Nov 2021 11:00:11 +0000
Message-ID: <142708.rc744112224@nixpkgs.nixlore.dev>
In-Reply-To: <142708.patch.992b117aae76@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.patch.992b117aae76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r744112224
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    exec = "gaphor";
> +    icon = "gaphor";
> +    comment = meta.description;
> +    desktopName = "Gaphor";
> +  };
> +
> +  postInstall = ''
> +    install -Dm644 $out/lib/python3.9/site-packages/gaphor/ui/icons/hicolor/scalable/apps/org.gaphor.Gaphor.svg $out/share/pixmaps/gaphor.svg

```suggestion
    install -Dm644 $out/${python.sitePackages}/gaphor/ui/icons/hicolor/scalable/apps/org.gaphor.Gaphor.svg $out/share/pixmaps/gaphor.svg
```

You then need to add `python` to the inputs as well.
