From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Fri, 01 Jul 2022 00:52:03 +0000
Message-ID: <179715.rc911537548@nixpkgs.nixlore.dev>
In-Reply-To: <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev> <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#discussion_r911537548
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/trackma/default.nix b/pkgs/tools/misc/trackma/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    repo = "trackma";
> +    rev = version;
> +    sha256 = "sha256-drc39ID4WYBQ/L2py57CB5OkQNfRKNigPQW0Lp8GIMc=";
> +  };
> +
> +  nativeBuildInputs =
> +    []
> +    ++ lib.optionals withGtk [ wrapGAppsHook ];

Cute but ugly. Embrace tradition.

```suggestion
  nativeBuildInputs = lib.optionals withGtk [ wrapGAppsHook ];
```
