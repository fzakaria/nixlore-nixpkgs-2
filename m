From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Tue, 11 Jul 2023 12:39:34 +0000
Message-ID: <239378.rc1259675303@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1259675303
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +      executable = true;
> +    };
> +in
> +stdenv.mkDerivation (finalAttrs:
> +let
> +  # For generating shell completion even when cross-compiling. Note that
> +  # binaries are statically linked so we can execute them without patching.
> +  nativeBin = finalAttrs.passthru.sources.${stdenv.buildPlatform.system} or null;

This should be using canExecute
