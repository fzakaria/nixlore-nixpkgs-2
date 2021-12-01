From: "klDen" <klDen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beyond-identity: init at 2.45.0-0
Date: Wed, 01 Dec 2021 20:32:44 +0000
Message-ID: <146068.rc760549226@nixpkgs.nixlore.dev>
In-Reply-To: <146068.rc759575707@nixpkgs.nixlore.dev>
References: <146068@nixpkgs.nixlore.dev> <146068.rc759575707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146068#discussion_r760549226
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

Nvm. I believe you meant to combine both initial `let` into one.
