From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/soju: add admin socket option and sojuctl wrapper
Date: Thu, 04 Apr 2024 06:25:10 +0000
Message-ID: <258520.rc1550996827@nixpkgs.nixlore.dev>
In-Reply-To: <258520.rc1541582878@nixpkgs.nixlore.dev>
References: <258520@nixpkgs.nixlore.dev> <258520.rc1541582878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258520#discussion_r1550996827
X-GitHub-Login: olivia-fl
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

Didn't know about these thanks!
