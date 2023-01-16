From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 16 Jan 2023 13:17:58 +0000
Message-ID: <210685.rc1071236598@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.b7eb5d387c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1071236598
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/julia/with-packages.nix b/pkgs/development/compilers/julia/with-packages.nix
> @@ -0,0 +1,49 @@
> [...]
> +      profile = ''
> +          export FONTCONFIG_FILE=/etc/fonts/fonts.conf
> +          export GDK_BACKEND="x11,*"
> +          '';
> +
> +      runScript = "${julia}/bin/julia";
> +
> +      passthru = { inherit juliaPackages withPackages; };

sorry, the comment would have been better placed here, maybe passthrough meta and version, too
