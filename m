From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system76-oled: init at 0.1.4
Date: Tue, 25 Jan 2022 01:16:24 +0000
Message-ID: <156637.rc791279457@nixpkgs.nixlore.dev>
In-Reply-To: <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
References: <156637@nixpkgs.nixlore.dev> <156637.patch.2a48bde317ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156637#discussion_r791279457
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-oled/default.nix b/pkgs/os-specific/linux/system76-oled/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoBuildFlags = [ ];
> +
> +  cargoSha256 = "sha256:13nhs17gzya1by5b301hl8q0pm9m9k1pnzmmgx1v1qam0zd7qj91";
> +
> +  installPhase = ''
> +    install -D -m -0644 data/system76-oled.desktop $out/etc/xdg/autostart/system76-oled.desktop
> +    install -D -m 0755 target/*/release/system76-oled $out/bin/system76-oled
> +  '';

```suggestion
  postInstall = ''
    install -D -m -0644 data/system76-oled.desktop $out/etc/xdg/autostart/system76-oled.desktop
  '';
```
The normal rust hooks already take care of copying the binary for you
