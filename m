From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Tue, 07 Mar 2023 19:34:10 +0000
Message-ID: <180469.rc1128462437@nixpkgs.nixlore.dev>
In-Reply-To: <180469.patch.274100c1ef61@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.patch.274100c1ef61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1128462437
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/authelia.nix b/nixos/tests/authelia.nix
> @@ -0,0 +1,172 @@
> [...]
> +    authelia.wait_for_unit("traefik.service")
> +    authelia.wait_for_unit("authelia-main.service")
> +    authelia.wait_for_open_port(443)
> +    authelia.wait_for_unit("multi-user.target")
> +
> +    with subtest("Check for authelia"):
> +      # expect the login page
> +      assert "Login - Authelia" in authelia.succeed("curl --insecure -sSf -H Host:auth.example.com https://authelia:443/")

Please add error message to your asserts: `assert condition, "error in case assert is violated"`
