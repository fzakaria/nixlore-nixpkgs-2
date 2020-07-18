From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Sat, 18 Jul 2020 10:35:32 +0000
Message-ID: <93401.rc456776276@nixpkgs.nixlore.dev>
In-Reply-To: <93401.patch.5d4cb57ad10c@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.patch.5d4cb57ad10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r456776276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "numediart";
> +    repo = "MBROLA-voices";
> +    rev = "fe05a0ccef6a941207fd6aaad0b31294a1f93a51";  # using latest commit
> +    sha256 = "1w0y2xjp9rndwdjagp2wxh656mdm3d6w9cs411g27rjyfy1205a0";
> +  };
> +
> +  installPhase = ''
> +    install -D Bin/mbrola $out/bin/mbrola

When overriding `installPhase`, you should also provide `runHook preInstall` and `runHook postInstall`.
