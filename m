From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciel: init at 3.1.3
Date: Wed, 22 Mar 2023 13:55:31 +0000
Message-ID: <220006.rc1144854617@nixpkgs.nixlore.dev>
In-Reply-To: <220006.patch.c5ab8fd93f93@nixpkgs.nixlore.dev>
References: <220006@nixpkgs.nixlore.dev> <220006.patch.c5ab8fd93f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220006#discussion_r1144854617
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/ciel/default.nix b/pkgs/tools/package-management/ciel/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    mv -v "$out/bin/ciel-rs" "$out/bin/ciel"
> +
> +    # From install-assets.sh
> +    install -d "$out/libexec/ciel-plugin"
> +    install -Dvm755 plugins/* "$out/libexec/ciel-plugin"

```suggestion
    install -Dm555 -t "$out/libexec/ciel-plugin" plugins/*
```
