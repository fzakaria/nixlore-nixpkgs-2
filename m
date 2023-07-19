From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresolv: fix openresolv -R command
Date: Wed, 19 Jul 2023 17:46:07 +0000
Message-ID: <243691.rc1268436796@nixpkgs.nixlore.dev>
In-Reply-To: <243691.patch.a6d1d0401262@nixpkgs.nixlore.dev>
References: <243691@nixpkgs.nixlore.dev> <243691.patch.a6d1d0401262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243691#discussion_r1268436796
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openresolv/default.nix b/pkgs/tools/networking/openresolv/default.nix
> @@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
>    installFlags = [ "SYSCONFDIR=$(out)/etc" ];
>  
>    postInstall = ''
> -    wrapProgram "$out/sbin/resolvconf" --set PATH "${coreutils}/bin"
> +    wrapProgram "$out/sbin/resolvconf" --set PATH "${lib.makeBinPath [ coreutils sed ]}"

```suggestion
    wrapProgram "$out/sbin/resolvconf" --set PATH "${lib.makeBinPath [ coreutils gnused ]}"
```
