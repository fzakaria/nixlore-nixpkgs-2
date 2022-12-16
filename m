From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Fri, 16 Dec 2022 22:58:20 +0000
Message-ID: <206286.rc1051222831@nixpkgs.nixlore.dev>
In-Reply-To: <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.patch.716356859c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1051222831
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/xe-guest-utilities/default.nix b/pkgs/tools/virtualization/xe-guest-utilities/default.nix
> @@ -1,82 +1,35 @@
> [...]
> -    os_minorver="''${VERSION_ID#*.}"
> -    os_uname="$(uname -r)"
> -    os_name="$PRETTY_NAME"
> -    EOF
> -    EOS
> -    chmod 0755 "$out/bin/xe-linux-distribution"
> +    install -Dt $out/bin build/stage/usr/{,s}bin/*
> +    install -Dt $out/etc/udev/rules.d build/stage/etc/udev/rules.d/*

```suggestion
    runHook preInstall
    install -Dt $out/bin build/stage/usr/{,s}bin/*
    install -Dt $out/etc/udev/rules.d build/stage/etc/udev/rules.d/*
    runHook postInstall
```
