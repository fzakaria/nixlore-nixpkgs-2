From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mac-fdisk & pdisk: init
Date: Wed, 12 Oct 2022 18:55:14 +0000
Message-ID: <193551.rc993798872@nixpkgs.nixlore.dev>
In-Reply-To: <193551.patch.28726fadc08f@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev> <193551.patch.28726fadc08f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551#discussion_r993798872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pdisk/default.nix b/pkgs/tools/system/pdisk/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    for bin in pdisk cvt_pt; do
> +      install -Dm755 {,$out/bin/}$bin
> +    done

```suggestion
    install -Dm755 cvt_pt $out/bin/cvt_pt
    install -Dm755 pdisk $out/bin/pdisk
```
