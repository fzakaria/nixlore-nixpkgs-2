From: "amz-x" <amz-x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: added aarch64-linux support
Date: Mon, 07 Aug 2023 18:32:48 +0000
Message-ID: <247769.rc1286259590@nixpkgs.nixlore.dev>
In-Reply-To: <247769.rc1286187132@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev> <247769.rc1286187132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769#discussion_r1286259590
X-GitHub-Login: amz-x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -17,7 +17,10 @@ let
> [...]
> -    src = fetchurl {
> +    src = if stdenv.hostPlatform.system == "aarch64-linux" then fetchurl {
> +      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}/onlyoffice-documentserver_arm64.deb";
> +      sha256 = "sha256-JHDdwLAfrH+hKF0c1UqcjwxTdeYFjWVEjzjG8HTcqaA=";
> +    } else fetchurl {
>        url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${lib.concatStringsSep "." (lib.take 3 (lib.splitVersion version))}/onlyoffice-documentserver_amd64.deb";
>        sha256 = "sha256-FL09EXxQlUZuJMMHYu9tSOH8ARPgzoqAKmQYV6225PU=";
>      };

@SuperSandro2000 I agree completely, but it is only those two system architectures being supported at the moment and the only other example I could find is the following [package / commit](https://github.com/NixOS/nixpkgs/commit/39f4c0ae138d432a8b5ca77cf804e38ad456e9af).
