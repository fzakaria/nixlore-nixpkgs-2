From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 21:34:28 +0000
Message-ID: <216003.rc1233385141@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215048561@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215048561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233385141
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    hash = "sha256-55RqdRu/Hi2OTiLjAFJ6Gdgg9iO5NIIJCsOkUQjR9hk=";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    curl qtbase avahiWithLibdnssdCompat
> +  ] ++ (with xorg; [
> +    libX11 libXext libXtst libXinerama libXrandr libXdmcp libICE libSM

But where would those things come from? They live in `xorg`, so they aren't visible unprefixed without the `with xorg`.
