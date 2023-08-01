From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dayon: init at 11.0.7
Date: Tue, 01 Aug 2023 11:22:56 +0000
Message-ID: <226155.rc1280485294@nixpkgs.nixlore.dev>
In-Reply-To: <226155.rc1170175628@nixpkgs.nixlore.dev>
References: <226155@nixpkgs.nixlore.dev> <226155.rc1170175628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226155#discussion_r1280485294
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/dayon/default.nix b/pkgs/applications/networking/remote/dayon/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-3TbJVM5po4aUAOsY7JJs/b5tUzH3WGnca/H83IeMQ2s=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace resources/deb/dayon_assisted.desktop resources/deb/dayon_assistant.desktop \
> +      --replace "Exec=/usr/bin" "Exec=$out/bin" \
> +      --replace "Icon=/usr/bin/dayon/dayon.png" "Icon=dayon.png"

I proposed a patch upstream https://github.com/RetGal/Dayon/pull/66
