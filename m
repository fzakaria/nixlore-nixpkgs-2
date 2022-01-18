From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Tue, 18 Jan 2022 10:12:06 +0000
Message-ID: <153228.rc786598652@nixpkgs.nixlore.dev>
In-Reply-To: <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r786598652
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    fpc
> +    which
> +    autoPatchelfHook
> +    qt5.wrapQtAppsHook
> +  ];

```suggestion
  nativeBuildInputs = [ lazarus fpc ]
    ++ lib.optional (widgetset == "qt5") qt5.wrapQtAppsHook;
```
