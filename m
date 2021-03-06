From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: 2.3.13 -> 2.3.14, dovecot_pigeonhole: 0.5.13 -> 0.5.14
Date: Sat, 06 Mar 2021 00:38:41 +0000
Message-ID: <115153.rc588799647@nixpkgs.nixlore.dev>
In-Reply-To: <115153.patch.0b6c9a4c38d5@nixpkgs.nixlore.dev>
References: <115153@nixpkgs.nixlore.dev> <115153.patch.0b6c9a4c38d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115153#discussion_r588799647
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dovecot/default.nix b/pkgs/servers/mail/dovecot/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://dovecot.org/releases/2.3/${pname}-${version}.tar.gz";

```suggestion
    url = "https://dovecot.org/releases/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
```
https://github.com/NixOS/nixpkgs/blob/102eb68ceecbbd32ab1906a53ef5a7269dc9794a/lib/versions.nix#L38-L47
