From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Wed, 27 Mar 2024 17:51:39 +0000
Message-ID: <258520.rc1541582878@nixpkgs.nixlore.dev>
In-Reply-To: <258520.patch.e9fed4bcad77@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.patch.e9fed4bcad77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1541582878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/soju.nix b/nixos/tests/soju.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pass = "hunter2";
> +
> +  tls-cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
> +    openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -days 36500 \
> +      -subj '/CN=${domain}' -extensions v3_req \
> +      -addext 'subjectAltName = DNS:*.${domain}'
> +    install -D -t $out key.pem cert.pem
> +  '';

Can't we use the existing snake oil certs?
