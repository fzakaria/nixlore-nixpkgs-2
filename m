From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: init at 8.0
Date: Mon, 24 Jul 2023 20:52:31 +0000
Message-ID: <244761.rc1272744582@nixpkgs.nixlore.dev>
In-Reply-To: <244761.patch.f1a2ebf21f87@nixpkgs.nixlore.dev>
References: <244761@nixpkgs.nixlore.dev> <244761.patch.f1a2ebf21f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244761#discussion_r1272744582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    powershell
> +  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ autoSignDarwinBinariesHook ];
> +
> +  # https://github.com/NixOS/nixpkgs/issues/38991
> +  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> +  env.LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";

Could also be just a warning
