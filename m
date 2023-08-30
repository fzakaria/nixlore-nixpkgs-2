From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quark-goldleaf: init at 1.0.0
Date: Wed, 30 Aug 2023 08:02:34 +0000
Message-ID: <251015.rc1309855537@nixpkgs.nixlore.dev>
In-Reply-To: <251015.r1602089626@nixpkgs.nixlore.dev>
References: <251015@nixpkgs.nixlore.dev> <251015.r1602089626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251015#discussion_r1309855537
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/quark-goldleaf/default.nix b/pkgs/applications/misc/quark-goldleaf/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +      You can either do this by enabling the NixOS module `programs.quark-goldleaf`
> +      or by adding the package to `services.udev.packages`
> +    '';
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "quark-goldleaf";
> +    maintainers = with lib.maintainers; [ tomasajt ];
> +    platforms = lib.platforms.unix;

Has this been verified? `unix` is quite large and includes everything. BSDs, Linux, MacOS and Cygwin for Windows. Probably good to look at what platforms `JavaFX` and `udev/rules.d/` are supported on.
