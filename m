From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 18:59:29 +0000
Message-ID: <193551.rc993802208@nixpkgs.nixlore.dev>
In-Reply-To: <193551.patch.24c428a583ed@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.patch.24c428a583ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993802208
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/mac-fdisk/default.nix b/pkgs/tools/system/mac-fdisk/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  hardeningDisable = [ "format" ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/sbin
> +    install -m755 pdisk $out/sbin/mac-fdisk
> +    install -m755 fdisk $out/sbin/pmac-fdisk

```suggestion
    install -Dm755 pdisk $out/sbin/mac-fdisk
    install -Dm755 fdisk $out/sbin/pmac-fdisk
```
