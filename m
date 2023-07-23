From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Sun, 23 Jul 2023 22:48:35 +0000
Message-ID: <239378.rc1271571952@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1271571952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  pname = "yandexcloud-cli";
> +  inherit version;
> +
> +  src = finalAttrs.passthru.sources.${stdenv.hostPlatform.system};
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ] ++ lib.optional (nativeBin != null) installShellFiles;

```suggestion
  nativeBuildInputs = [ installShellFiles makeBinaryWrapper ];
```
