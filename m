From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.8.4 -> 1.8.9
Date: Sun, 15 May 2022 06:52:32 +0000
Message-ID: <171698.rc873119245@nixpkgs.nixlore.dev>
In-Reply-To: <171698.patch.fc9ca5c322ed@nixpkgs.nixlore.dev>
References: <171698@nixpkgs.nixlore.dev> <171698.patch.fc9ca5c322ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171698#discussion_r873119245
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/zerotierone/default.nix b/pkgs/tools/networking/zerotierone/default.nix
> @@ -20,9 +42,22 @@ stdenv.mkDerivation rec {
>        --replace 'armv5' 'armv6'
>    '';
>  
> +  cargoDeps = rustPlatform.importCargoLock { inherit lockFile; };

Please check if this works with ofborg:
```
  cargoDeps = rustPlatform.fetchCargoTarball {
    src = "${src}/zeroidc";
    name = "${pname}-${version}";
    sha256 = "sha256-PDsJtz279P2IpgiL0T92IbcANeGSUnGKhEH1dj9VtbM=";
  };
```
