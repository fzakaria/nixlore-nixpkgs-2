From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Wed, 13 Jul 2022 16:54:14 +0000
Message-ID: <181261.rc920305814@nixpkgs.nixlore.dev>
In-Reply-To: <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.patch.dd927c3f52aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r920305814
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha1 = "sha1-Po8xO07E7rDZqxvzRDJj6TbeZzQ=";
> +  };
> +
> +  # https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=01db544de893262e857685e11b33c2a74210181f
> +  # Without this it produces some weird missing symbol error in glibc
> +  patches = [ ./gentoo-help.patch ];

You can fetch the [patch](https://gitweb.gentoo.org/repo/gentoo.git/plain/app-crypt/adcli/files/adcli-0.9.1-glibc-2.34-resolv.patch?id=01db544de893262e857685e11b33c2a74210181f) directly without a need to add it to Nixpkgs using `fetchpatch`.
