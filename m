From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openfortivpn: fix on darwin
Date: Mon, 25 Oct 2021 13:37:46 +0000
Message-ID: <142854.rc735607817@nixpkgs.nixlore.dev>
In-Reply-To: <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
References: <142854@nixpkgs.nixlore.dev> <142854.patch.d087b87ace5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142854#discussion_r735607817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openfortivpn/default.nix b/pkgs/tools/networking/openfortivpn/default.nix
> @@ -26,15 +28,17 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags = [
>      "--sysconfdir=/etc"
> -    "--with-pppd=${ppp}/bin/pppd"
>    ]
> -  ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system";
> +  ++ lib.optional withSystemd "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
> +  ++ lib.optional withPpp     "--with-pppd=${ppp}/bin/pppd"
> +  ;

```suggestion
  ++ lib.optional withPpp "--with-pppd=${ppp}/bin/pppd";
```
