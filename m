From: "klDen" <klDen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-identity: init at 2.45.0-0
Date: Tue, 30 Nov 2021 21:36:48 +0000
Message-ID: <146068.rc759678716@nixpkgs.nixlore.dev>
In-Reply-To: <146068.rc759575707@nixpkgs.nixlore.dev>
References: <146068@nixpkgs.nixlore.dev> <146068.rc759575707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146068#discussion_r759678716
X-GitHub-Login: klDen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/beyond-identity/default.nix b/pkgs/tools/security/beyond-identity/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  };
> +
> +  libPath = lib.makeLibraryPath ([
> +    glib glibc openssl tpm2-tss
> +    gtk3 gnome.gnome-keyring
> +    polkit polkit_gnome
> +  ]);
> +in let beyond-identity = stdenv.mkDerivation {

Or to move all the content in the first `let` into the 2nd `let`?
