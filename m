From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adcli: init at 0.9.1
Date: Fri, 15 Jul 2022 20:33:13 +0000
Message-ID: <181261.rc922498730@nixpkgs.nixlore.dev>
In-Reply-To: <181261.rc922230215@nixpkgs.nixlore.dev>
References: <181261@nixpkgs.nixlore.dev> <181261.rc922230215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181261#discussion_r922498730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/adcli/default.nix b/pkgs/os-specific/linux/adcli/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ autoreconfHook pkg-config ];
> +
> +  buildInputs = [ openldap libkrb5 libxslt cyrus_sasl util-linux ];
> +
> +  configureFlags = [ "--disable-doc" "--disable-debug" ];

Take a look at other packages using docbook. We have the xml files packaged and usually just need to add them to the build dependencies.
