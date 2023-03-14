From: "nikp123" <nikp123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: better compatibility with entreprise WiFi networks
Date: Tue, 14 Mar 2023 15:13:23 +0000
Message-ID: <219390.c1468294491@nixpkgs.nixlore.dev>
In-Reply-To: <219390@nixpkgs.nixlore.dev>
References: <219390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219390#issuecomment-1468294491
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're like me and can't be bothered with political issues with lowering security requirements, here's a copy/paste solution for you:
```
  nixpkgs.overlays = [
    ( self: super: {
      # Fix eduroam
      wpa_supplicant = super.wpa_supplicant.overrideAttrs (old: {
        patches = (old.patches or []) ++ [
          (super.fetchpatch {
            url = "https://raw.githubusercontent.com/NixOS/nixpkgs/8ac0502e07fc51cc6a39fb9c984feb500c0fd273/pkgs/os-specific/linux/wpa_supplicant/0002-Lower_security_level_for_tls_1.patch";
            sha256 = "sha256-ESL7OZhVZz+YhDqZSQzRyh8ZX9RmZi2EO8o7aLRODHY=";
          })
        ];
      });
    })
  ];
```

Credit goes to Zahrun and the debian maintainers ofc.
