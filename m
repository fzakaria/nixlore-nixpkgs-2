From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GlobalProtect-OpenConnect: init at 1.2.6
Date: Wed, 09 Dec 2020 19:29:31 +0000
Message-ID: <106465.rc539585911@nixpkgs.nixlore.dev>
In-Reply-To: <106465.patch.6160d7374f87@nixpkgs.nixlore.dev>
References: <106465@nixpkgs.nixlore.dev> <106465.patch.6160d7374f87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106465#discussion_r539585911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,11 +1,34 @@
> [...]
> +
> +    substituteInPlace $out/bin/vpnc-script \
> +      --replace "which" "type -P" \
> +      --replace "/sbin/resolvconf" "${openresolv}/bin/resolvconf";
> +
> +    wrapProgram $out/bin/vpnc-script \
> +      --set OS "Linux" \
> +      --prefix PATH : "${stdenv.lib.makeBinPath [ nettools gawk openresolv coreutils gnugrep ]}";

```suggestion
    mkdir -p $out/bin
    cp vpnc-script $out/bin

    substituteInPlace $out/bin/vpnc-script \
      --replace "which" "type -P" \
      --replace "/sbin/resolvconf" "${openresolv}/bin/resolvconf"

    wrapProgram $out/bin/vpnc-script \
      --set OS "Linux" \
      --prefix PATH : "${stdenv.lib.makeBinPath [ nettools gawk openresolv coreutils gnugrep ]}"
```

What happens if OS is set to Linux on darwin?
