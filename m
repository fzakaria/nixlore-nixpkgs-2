From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbrola: init at 3.3
Date: Thu, 18 Feb 2021 04:20:50 +0000
Message-ID: <93401.rc578122917@nixpkgs.nixlore.dev>
In-Reply-To: <93401.patch.5d4cb57ad10c@nixpkgs.nixlore.dev>
References: <93401@nixpkgs.nixlore.dev> <93401.patch.5d4cb57ad10c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93401#discussion_r578122917
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mbrola/default.nix b/pkgs/applications/audio/mbrola/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D Bin/mbrola $out/bin/mbrola
> +
> +    # TODO: package separately because it's very big
> +    install -d $out/share/mbrola/voices
> +    cp -R $voices/data/* $out/share/mbrola/voices/

Instead of inheriting above, you can just use `${voices}` here. That is better because it does not introduce unnecessary environment variables.
