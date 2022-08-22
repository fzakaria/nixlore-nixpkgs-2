From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at unstable-2022-08-04
Date: Mon, 22 Aug 2022 17:02:44 +0000
Message-ID: <187900.rc951679940@nixpkgs.nixlore.dev>
In-Reply-To: <187900.patch.ffd99e79b3c0@nixpkgs.nixlore.dev>
References: <187900@nixpkgs.nixlore.dev> <187900.patch.ffd99e79b3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187900#discussion_r951679940
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tessen/default.nix b/pkgs/tools/security/tessen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mkdir -p $out/share/man
> +    mkdir -p $out/etc/xdg/tessen
> +
> +    cp -a tessen $out/bin/tessen

You could use `install -D tessen $out/bin/tessen` and for non-binary files use `install -Dm644`, in order to replace both `mkdir -p` and the respective `cp` calls with one command.
