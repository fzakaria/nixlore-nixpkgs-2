From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xe-guest-utilities: 6.2.0 -> 7.30.0
Date: Sat, 17 Dec 2022 01:55:26 +0000
Message-ID: <206286.rc1051287214@nixpkgs.nixlore.dev>
In-Reply-To: <206286.rc1051222831@nixpkgs.nixlore.dev>
References: <206286@nixpkgs.nixlore.dev> <206286.rc1051222831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206286#discussion_r1051287214
X-GitHub-Login: rnhmjoj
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

Also quoting "$out" would be good.
