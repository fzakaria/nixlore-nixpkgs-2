From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 08:34:34 +0000
Message-ID: <251365.rc1306378919@nixpkgs.nixlore.dev>
In-Reply-To: <251365.patch.8ff7982c8a9b@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.patch.8ff7982c8a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306378919
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cosmic/panel/default.nix b/pkgs/applications/window-managers/cosmic/panel/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +      "launch-pad-0.1.0" = "sha256-gFtUtrD/cUVpLxPvg6iLxxAK97LTlvI4uLxo06UYIU4=";
> +      "smithay-0.3.0" = "sha256-qjnpDRzRL0FZ+QYjtD5JeITIY+sfY/yqETNtVT88Ge0=";
> +      "smithay-client-toolkit-0.17.0" = "sha256-v3FxzDypxSfbEU50+oDoqrGWPm+S+kDZQq//3Q4DDRU=";
> +      "xdg-shell-wrapper-0.1.0" = "sha256-Otxp8D5dNZl70K1ZIBswGj6K5soGVbVim7gutUHkBvw=";
> +    };
> +  };
> +
> +  nativeBuildInputs = [ cargo just pkg-config rustPlatform.cargoSetupHook ];

```suggestion
  nativeBuildInputs = [ cargo just pkg-config ];
```

Unfortunately `foo.bar` references (still) don't splice correctly, so you can't use `rustPlatform.cargoSetupHook` in `nativeBuildInputs`.  But you should get the hook automatically from `cargo`.
