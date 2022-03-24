From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sndio: install systemd service
Date: Thu, 24 Mar 2022 20:25:29 +0000
Message-ID: <165040.rc834697366@nixpkgs.nixlore.dev>
In-Reply-To: <165040.rc832896804@nixpkgs.nixlore.dev>
References: <165040@nixpkgs.nixlore.dev> <165040.rc832896804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165040#discussion_r834697366
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/sndio/default.nix b/pkgs/misc/sndio/default.nix
> @@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
>    buildInputs = lib.optional stdenv.hostPlatform.isLinux alsa-lib;
>  
> +  postInstall = lib.optionalString stdenv.hostPlatform.isLinux "install -Dm644 contrib/sndiod.service $out/lib/systemd/system/sndiod.service";

All right sounds good.
