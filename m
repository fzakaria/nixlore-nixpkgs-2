From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Mon, 27 Jun 2022 13:03:47 +0000
Message-ID: <178052.rc907365562@nixpkgs.nixlore.dev>
In-Reply-To: <178052.rc905712599@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.rc905712599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r907365562
X-GitHub-Login: pbsds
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

This is a prebuilt swagger index.html++ bundle made available at `http://.../swagger` for viewing the Polaris OpenAPI specification.
