From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stunnel: Make free-form
Date: Mon, 21 Feb 2022 21:37:24 +0000
Message-ID: <152065.rc811440302@nixpkgs.nixlore.dev>
In-Reply-To: <152065.patch.0e857fc1d92a@nixpkgs.nixlore.dev>
References: <152065@nixpkgs.nixlore.dev> <152065.patch.0e857fc1d92a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152065#discussion_r811440302
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/stunnel.nix b/nixos/tests/stunnel.nix
> @@ -0,0 +1,118 @@
> [...]
> +      from shlex import quote
> +
> +      start_all()
> +
> +      # Introduce server to client
> +      sergey.wait_for_file("/test-key-and-cert.pem")
> +      server_cert = sergey.succeed("cat /test-cert.pem")
> +      clint.succeed("echo %s > /authorized-server-cert.crt" % quote(server_cert))

(nitpick) might make sense to use the same copy code for first test and have `curl --cafile /authorized-server-cert.crt` instead of `--insecure` ? but to be honest the second tests's client stunnel will verify the server certificate so it doesn't really matter imo.
