From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] colloid: init at 2022-05-15
Date: Mon, 28 Aug 2023 05:01:23 +0000
Message-ID: <173069.rc1306909921@nixpkgs.nixlore.dev>
In-Reply-To: <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
References: <173069@nixpkgs.nixlore.dev> <173069.patch.492df93ca74f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173069#discussion_r1306909921
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/colloid/default.nix b/pkgs/data/themes/colloid/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    runHook preInstall
> +    HOME=./tmp
> +    bash install.sh -d $out/share/themes -t all ${lib.optionalString (tweaks != []) "--tweaks " + builtins.toString tweaks}
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    jdupes -L -r $out/share

Why is this necessary? If their build script is creating duplicates, that should be fixed upstream.
