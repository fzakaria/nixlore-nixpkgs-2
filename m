From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Mon, 30 Oct 2023 15:29:39 +0000
Message-ID: <254264.rc1376416692@nixpkgs.nixlore.dev>
In-Reply-To: <254264.patch.4f2eaf6a5ffb@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev> <254264.patch.4f2eaf6a5ffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#discussion_r1376416692
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  ];
> +
> +  # Also expose the udev rules here, so it can be used as:
> +  #   services.udev.packages = [ pkgs.bazecor ];
> +  # to allow non-root modifications to the keyboards.
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/bazecor-* $out/bin/bazecor

Forgot to ask, does this work for you? It stopped working for me after the 1.3.6 update and I had to change it to this: https://github.com/gvolpe/nix-config/commit/c60e2b1941ef36e7054d109b780c3823d14eed81

This is something that users won't be able to override without having to override the whole thing.
