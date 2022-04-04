From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argononed: init at unstable-2022-03-26
Date: Mon, 04 Apr 2022 21:31:17 +0000
Message-ID: <166988.rc842156791@nixpkgs.nixlore.dev>
In-Reply-To: <166988.patch.bfc562ab9ae6@nixpkgs.nixlore.dev>
References: <166988@nixpkgs.nixlore.dev> <166988.patch.bfc562ab9ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166988#discussion_r842156791
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/argononed/default.nix b/pkgs/misc/drivers/argononed/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    patchShebangs configure
> +  '';
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  buildInputs = [ dtc ];
> +
> +  installPhase = ''

When overwriting `installPhase` add the hooks:
```
runHook preInstall
# Code here
runHook postInstall
```

I usually add `installShellCompletion` to `postInstall`. [Example](https://github.com/NixOS/nixpkgs/blob/ed6b037a99ed182ca86d24477000210a167b3fcd/pkgs/applications/networking/cluster/argocd/default.nix#L49)
