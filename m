From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: init 0.3.8
Date: Wed, 29 Sep 2021 20:59:55 +0000
Message-ID: <139954.rc718881111@nixpkgs.nixlore.dev>
In-Reply-To: <139954.patch.d7ae51d4f6dc@nixpkgs.nixlore.dev>
References: <139954@nixpkgs.nixlore.dev> <139954.patch.d7ae51d4f6dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139954#discussion_r718881111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/regclient/default.nix b/pkgs/development/tools/regclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-X github.com/regclient/regclient/regclient.VCSRef=${commit}"
> +    "-X main.VCSRef=${commit}"
> +    "-X main.VCSTag=${tag}"
> +  ];
> +
> +  postInstall = lib.concatStringsSep "\n" (
> +      builtins.map (bin: "mkdir -p \$${bin}/bin && mv $out/bin/${bin} \$${bin}/bin/ && ln -s \$${bin}/bin/${bin} $out/bin/") bins
> +    );

Using a for loop here would make this a lot clearer and easier to understand.
