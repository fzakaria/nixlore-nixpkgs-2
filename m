From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Sun, 22 Nov 2020 18:42:47 +0000
Message-ID: <103138.rc528387308@nixpkgs.nixlore.dev>
In-Reply-To: <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.patch.60b730fd944b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r528387308
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pleroma.nix b/nixos/tests/pleroma.nix
> @@ -0,0 +1,265 @@
> [...]
> +
> +  tls-cert = pkgs.runCommandNoCC "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
> +    openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=pleroma.nixos.test'
> +    mkdir -p $out
> +    cp key.pem cert.pem $out
> +  '';
> +
> +  # Toot is preventing users from feeding login_cli a password non

nit: mind making the comment style consistent with the others?
