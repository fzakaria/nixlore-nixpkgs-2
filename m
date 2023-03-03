From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: fix CVE-2023-26463
Date: Fri, 03 Mar 2023 12:47:00 +0000
Message-ID: <219350.rc1124408313@nixpkgs.nixlore.dev>
In-Reply-To: <219350.patch.56227123fc7a@nixpkgs.nixlore.dev>
References: <219350@nixpkgs.nixlore.dev> <219350.patch.56227123fc7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219350#discussion_r1124408313
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/strongswan/default.nix b/pkgs/tools/networking/strongswan/default.nix
> @@ -41,6 +48,7 @@ stdenv.mkDerivation rec {
>      ./ext_auth-path.patch
>      ./firewall_defaults.patch
>      ./updown-path.patch
> +    cve_2023_26463_patch

```suggestion
    (fetchpatch {
      # https://www.strongswan.org/blog/2023/03/02/strongswan-vulnerability-(cve-2023-26463).html
      name = "CVE-2023-26463.patch";
      url = "https://download.strongswan.org/security/CVE-2023-26463/strongswan-5.9.8-5.9.9_tls_auth_bypass_exp_pointer.patch";
      hash = "sha256-FrD7fXS8jRkdA99qhDhHo70AiBoAhuTJnw2a4WugeJg=";
    })
```

You can put `fetchpatch` directly into `patches` by enclosing it in round brackets. Also, please try to use hash wherever possible.
