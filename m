From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Mon, 29 Aug 2022 16:59:39 +0000
Message-ID: <185503.rc957580010@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.04c34e130b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r957580010
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    hash = "sha256-o8fntnEDRRtxDHsqHTJ3GoHpFtRpuwPQQJ+kxHV1NKA=";
> +  };
> +
> +  cargoHash = "sha256-oyX+v2dJ54GXd0XdesZC/zw7FXtFfx6qOJgX4OJLR+A=";
> +
> +  # Do not run tests, because currently some tests require ganache (https://www.npmjs.com/package/ganache),
> +  # and I haven't figured out how to import ganache into Nixpkgs.
> +  doCheck = false;

Try adding `nodePackages.ganache` to `nativeBuildInputs`.
