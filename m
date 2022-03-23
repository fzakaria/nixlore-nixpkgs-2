From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sndio: install systemd service
Date: Wed, 23 Mar 2022 06:38:33 +0000
Message-ID: <165040.rc832896804@nixpkgs.nixlore.dev>
In-Reply-To: <165040.patch.e3c0eb7171a8@nixpkgs.nixlore.dev>
References: <165040@nixpkgs.nixlore.dev> <165040.patch.e3c0eb7171a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165040#discussion_r832896804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sndio/default.nix b/pkgs/misc/sndio/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
>    buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib;
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux "install -Dm644 contrib/sndiod.service $out/lib/systemd/system/sndiod.service";

```suggestion
  postInstall = ''
    install -Dm644 contrib/sndiod.service $out/lib/systemd/system/sndiod.service
  '';
```
There is no harm having that file on darwin, too.
