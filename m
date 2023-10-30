From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Mon, 30 Oct 2023 11:53:37 +0000
Message-ID: <254264.rc1376078918@nixpkgs.nixlore.dev>
In-Reply-To: <254264.rc1376026471@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev> <254264.rc1376026471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#discussion_r1376078918
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bazecor/default.nix b/pkgs/applications/misc/bazecor/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  #   services.udev.packages = [ pkgs.bazecor ];
> +  # to allow non-root modifications to the keyboards.
> +
> +  extraInstallCommands = ''
> +    mv $out/bin/bazecor-* $out/bin/bazecor
> +
> +    mkdir -p $out/lib/udev/rules.d
> +    ln -s --target-directory=$out/lib/udev/rules.d ${./10-dygma.rules}

Sure, I wasn't aware of that function, thanks!
