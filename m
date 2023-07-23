From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Sun, 23 Jul 2023 22:51:04 +0000
Message-ID: <239378.rc1271572285@nixpkgs.nixlore.dev>
In-Reply-To: <239378.rc1259675303@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev> <239378.rc1259675303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1271572285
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

I haven't seen this before in the code and would like to avoid the special exception here

```suggestion
  nativeBin = stdenv.buildPlatform.system} or null;
```
