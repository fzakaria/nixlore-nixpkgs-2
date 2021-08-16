From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpg123: Refactor, 1.26.5 -> 1.28.2
Date: Mon, 16 Aug 2021 19:46:21 +0000
Message-ID: <134349.rc689811877@nixpkgs.nixlore.dev>
In-Reply-To: <134349.patch.beb286364694@nixpkgs.nixlore.dev>
References: <134349@nixpkgs.nixlore.dev> <134349.patch.beb286364694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134349#discussion_r689811877
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mpg123/default.nix b/pkgs/applications/audio/mpg123/default.nix
> @@ -1,31 +1,53 @@
> [...]
> +  configureFlags = [
> +    "--with-audio=${lib.strings.concatStringsSep "," (
> +      lib.optional withJack "jack"
> +      ++ lib.optional withPulse "pulse"
> +      ++ lib.optional stdenv.hostPlatform.isLinux "alsa"
> +      ++ lib.optional stdenv.hostPlatform.isDarwin "coreaudio"
> +      ++ [ "dummy" ]
> +    )}"

I don't like this but it's required to get a reasonable API preference order, otherwise we get `alsa oss jack pulse dummy` in 1.26.5 and `pulse alsa oss jack dummy` in 1.28.2 which are kinda sub-optimal?
