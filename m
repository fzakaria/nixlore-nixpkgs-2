From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Sun, 23 Jul 2023 22:49:37 +0000
Message-ID: <239378.rc1271572098@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1271572098
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  # binaries are statically linked so we can execute them without patching.
> +  nativeBin = finalAttrs.passthru.sources.${stdenv.buildPlatform.system} or null;
> +in
> +{
> +  pname = "yandexcloud-cli";
> +  inherit version;
> +
> +  src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};

```suggestion
  src = sources.${stdenv.hostPlatform.system};
```
allowing modifications to the package by overriding passthru is hacky
