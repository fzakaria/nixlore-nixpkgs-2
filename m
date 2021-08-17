From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/sd_image: fix armv7l build
Date: Tue, 17 Aug 2021 07:01:56 +0000
Message-ID: <134403.rc690090345@nixpkgs.nixlore.dev>
In-Reply-To: <134403.patch.c6f73e4badf4@nixpkgs.nixlore.dev>
References: <134403@nixpkgs.nixlore.dev> <134403.patch.c6f73e4badf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134403#discussion_r690090345
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -139,6 +139,8 @@ stdenv.mkDerivation rec {
>      ++ optional (!enablePam) "--without-pam"
>      ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
>      "--bundled-libraries=!asn1_compile,!compile_et"
> +  ] ++ optional stdenv.isAarch32 [
> +    "--jobs 1"

```suggestion
    # https://bugs.gentoo.org/683148
    "--jobs 1"
```
