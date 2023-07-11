From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-cloud: init at 0.129.0
Date: Tue, 11 Jul 2023 12:39:53 +0000
Message-ID: <239378.rc1259675642@nixpkgs.nixlore.dev>
In-Reply-To: <239378@nixpkgs.nixlore.dev>
References: <239378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239378#discussion_r1259675642
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/yandexcloud-cli/default.nix b/pkgs/tools/admin/yandexcloud-cli/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -a $src $out/bin/${bin}
> +
> +    ${lib.optionalString (nativeBin != null) ''
> +      installShellCompletion --cmd yc \
> +        --bash <(${nativeBin} completion bash) \
> +        --zsh <(${nativeBin} completion zsh)
> +    ''}

```suggestion
  '' + lib.optionalString (nativeBin != null) ''
      installShellCompletion --cmd yc \
        --bash <(${nativeBin} completion bash) \
        --zsh <(${nativeBin} completion zsh)
  '' + ''
```
