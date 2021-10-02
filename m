From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Support virtual Nintendo Switch Pro controllers in joycond
Date: Sat, 02 Oct 2021 04:23:36 +0000
Message-ID: <139502.rc720623907@nixpkgs.nixlore.dev>
In-Reply-To: <139502.patch.d677a0d3257f@nixpkgs.nixlore.dev>
References: <139502@nixpkgs.nixlore.dev> <139502.patch.d677a0d3257f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139502#discussion_r720623907
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/joycond/default.nix b/pkgs/os-specific/linux/joycond/default.nix
> @@ -25,6 +25,9 @@ stdenv.mkDerivation rec {
>  
>      substituteInPlace $out/etc/systemd/system/joycond.service --replace \
>        "ExecStart=/usr/bin/joycond" "ExecStart=$out/bin/joycond"
> +
> +    substituteInPlace $out/etc/udev/rules.d/89-joycond.rules --replace \
> +      "/bin/setfacl"  "${acl}/bin/setfacl"

This is necessary because [89-joycond.rules](https://github.com/DanielOgorchock/joycond/blob/f9a66914622514c13997c2bf7ec20fa98e9dfc1d/udev/89-joycond.rules) hardcodes `/bin/setfacl` [here](https://github.com/DanielOgorchock/joycond/blob/f9a66914622514c13997c2bf7ec20fa98e9dfc1d/udev/89-joycond.rules#L3) and [here](https://github.com/DanielOgorchock/joycond/blob/f9a66914622514c13997c2bf7ec20fa98e9dfc1d/udev/89-joycond.rules#L5)
