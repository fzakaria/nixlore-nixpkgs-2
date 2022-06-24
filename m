From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Fri, 24 Jun 2022 04:46:34 +0000
Message-ID: <178052.rc905712599@nixpkgs.nixlore.dev>
In-Reply-To: <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.patch.efafbef585de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r905712599
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  # compile-time environment variables
> +  POLARIS_WEB_DIR = "${polaris-web}/share/polaris-web";
> +  POLARIS_SWAGGER_DIR = "${placeholder "out"}/swagger";
> +
> +  postInstall = ''
> +    cp -r docs/swagger $out/
> +  '';

is this for running tests? If they're not needed during runtime they probably shouldn't be installed or at least they probably go to `$out/share/docs/swagger` (or even better to `$doc/share/docs/swagger` or `$swagger`)
