From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Thu, 18 Nov 2021 12:15:29 +0000
Message-ID: <138940.rc752184401@nixpkgs.nixlore.dev>
In-Reply-To: <138940.rc752179499@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev> <138940.rc752179499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#discussion_r752184401
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cambalache/default.nix b/pkgs/development/tools/cambalache/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    patchShebangs postinstall.py
> +  '';
> +
> +  preFixup = ''
> +    # Let python wrapper use GNOME flags.
> +    makeWrapperArgs+=(
> +      # For gtk4-broadwayd
> +      --prefix PATH : "${gtk4.dev}/bin"

`lib.getBin` does not respect `outputBin` attribute. I thought about making `lib.getOutput "xxx"` consider `outputXxx` attribute in the past but was not sure about the consequences – some packages split programs between multiple outputs.
