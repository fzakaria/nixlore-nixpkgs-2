From: "amesgen" <amesgen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazecor: init at 1.3.6
Date: Mon, 30 Oct 2023 11:17:19 +0000
Message-ID: <254264.rc1376042460@nixpkgs.nixlore.dev>
In-Reply-To: <254264.rc1376026471@nixpkgs.nixlore.dev>
References: <254264@nixpkgs.nixlore.dev> <254264.rc1376026471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254264#discussion_r1376042460
X-GitHub-Login: amesgen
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

Would something like this work for you?
```nix
pkgs.applyPatches {
  src = pkgs.bazecor;
  postPatch = ''
    rm lib/udev/rules.d/*-10-dygma.rules
    echo 'SOMETHING ELSE' > lib/udev/rules.d/10-dygma.rules
  '';
}
```
