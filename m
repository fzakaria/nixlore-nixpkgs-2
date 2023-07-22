From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ilspycmd: init at 8.0
Date: Sat, 22 Jul 2023 08:50:24 +0000
Message-ID: <244761.rc1271270228@nixpkgs.nixlore.dev>
In-Reply-To: <244761.patch.f1a2ebf21f87@nixpkgs.nixlore.dev>
References: <244761@nixpkgs.nixlore.dev> <244761.patch.f1a2ebf21f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244761#discussion_r1271270228
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    powershell
> +  ] ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [ autoSignDarwinBinariesHook ];
> +
> +  # https://github.com/NixOS/nixpkgs/issues/38991
> +  # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
> +  LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";

```suggestion
  env.LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
```
