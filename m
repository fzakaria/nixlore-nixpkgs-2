From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Fri, 15 Jul 2022 19:53:48 +0000
Message-ID: <181261.rc922476760@nixpkgs.nixlore.dev>
In-Reply-To: <181261.rc922230405@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.rc922230405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r922476760
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  buildInputs = [ openldap libkrb5 libxslt cyrus_sasl util-linux ];
> +
> +  configureFlags = [ "--disable-doc" "--disable-debug" ];
> +
> +  # Using postInstall doesn't work; makefile wants to install to /sbin by default

Looking at it, I'd have to patch a `Makefile.am`. Let me know if that preferable to the current solution
