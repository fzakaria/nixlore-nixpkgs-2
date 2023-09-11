From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: init at 0.8.3
Date: Mon, 11 Sep 2023 02:02:35 +0000
Message-ID: <241587.rc1320923162@nixpkgs.nixlore.dev>
In-Reply-To: <241587.patch.870cbab262f6@nixpkgs.nixlore.dev>
References: <241587@nixpkgs.nixlore.dev> <241587.patch.870cbab262f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241587#discussion_r1320923162
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/lutgen/default.nix b/pkgs/applications/graphics/lutgen/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoHash = "sha256-hMbrzjfLSawrm+GmtLx7sQ7atr1aV2RU9rJXgun6HR8=";
> +
> +  meta = with lib; {
> +    description = "A blazingly fast interpolated LUT generator and applicator for arbitrary and popular color palettes";
> +    homepage = "https://github.com/ozwaldorf/lutgen-rs";
> +    maintainers = with maintainers; [ zzzsy ];
> +    mainProgram = "lutgen";
> +    platforms = platforms.unix;

```suggestion
```

`rustPlatforms` already sets this; you should keep this except if the upstream project suggests otherwise (e.g., a kernel module for Linux certainly will not build on Darwin).
