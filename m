From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ktfmt: init at 0.46
Date: Wed, 20 Sep 2023 18:29:55 +0000
Message-ID: <256117.rc1332029875@nixpkgs.nixlore.dev>
In-Reply-To: <256117.rc1331879866@nixpkgs.nixlore.dev>
References: <256117@nixpkgs.nixlore.dev> <256117.rc1331879866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256117#discussion_r1332029875
X-GitHub-Login: ghostbuster91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ktfmt/default.nix b/pkgs/development/tools/ktfmt/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-OIbJ+J5LX6SPv5tuAiY66v/edeM7nFPHj90GXV6zaxw=";
> +  };
> +
> +  mvnHash = "sha256-pzMjkkdkbVqVxZPW2I0YWPl5/l6+SyNkhd6gkm9Uoyc=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/ktfmt

afaik `install` requires directories to exist and will return error if they are missing. Or are you suggesting that I should reuse the `bin` directory?
