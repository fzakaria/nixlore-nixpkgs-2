From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-leap: init at unstable-2023-05-24
Date: Sun, 18 Jun 2023 21:43:29 +0000
Message-ID: <216003.rc1233386492@nixpkgs.nixlore.dev>
In-Reply-To: <216003.rc1215047817@nixpkgs.nixlore.dev>
References: <216003@nixpkgs.nixlore.dev> <216003.rc1215047817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216003#discussion_r1233386492
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [
> +    curl qtbase avahiWithLibdnssdCompat
> +  ] ++ (with xorg; [
> +    libX11 libXext libXtst libXinerama libXrandr libXdmcp libICE libSM
> +  ]) ++ lib.optionals (libei != null) [

Sorry, did you mean to include a new `withLibei` parameter in your function parameters suggestion above? Or does it come from somewhere else?
(Should we use the new kebab-case convention here, making it `with-libei`?)
