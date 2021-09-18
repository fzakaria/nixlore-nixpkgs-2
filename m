From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seatd: 0.5.0 -> 0.6.2
Date: Sat, 18 Sep 2021 12:03:36 +0000
Message-ID: <138408.rc711581377@nixpkgs.nixlore.dev>
In-Reply-To: <138408.patch.bdac6826b78c@nixpkgs.nixlore.dev>
References: <138408@nixpkgs.nixlore.dev> <138408.patch.bdac6826b78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138408#discussion_r711581377
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
> @@ -27,7 +27,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ systemd ];
>  
> -  mesonFlags = [ "-Dlogind=enabled" "-Dbuiltin=enabled" ];
> +  mesonFlags = [
> +    "-Dlogind=enabled"
> +    "-Dlibseat-logind=systemd"
> +    "-Dbuiltin=enabled"

```suggestion
    "-Dlibseat-logind=systemd"
    "-Dlibseat-builtin=enabled"
```
