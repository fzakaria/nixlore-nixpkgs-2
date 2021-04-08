From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] musl fixes
Date: Thu, 08 Apr 2021 14:14:58 +0000
Message-ID: <115841.rc609748338@nixpkgs.nixlore.dev>
In-Reply-To: <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
References: <115841@nixpkgs.nixlore.dev> <115841.patch.2c7f622e4f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115841#discussion_r609748338
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -57,9 +58,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config perl ];
>  
> -  buildInputs = [ python3 ]
> -    ++ lib.optionals stdenv.isLinux [ dbus polkit systemd ]
> -    ++ lib.optionals stdenv.isDarwin [ IOKit ];
> +  buildInputs = [ python3 ] ++ lib.optionals stdenv.isLinux [
> +    dbus

```suggestion
    dbus
    polkit
```
