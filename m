From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 19:50:29 +0000
Message-ID: <245005.rc1430583553@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1430575007@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1430575007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1430583553
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/monado.nix b/nixos/tests/monado.nix
> @@ -0,0 +1,39 @@
> [...]
> +      machine.succeed("loginctl enable-linger alice")
> +      machine.wait_for_unit("user@${userId}.service")
> +
> +      machine.wait_for_unit("monado.socket", "alice")
> +      machine.systemctl("start monado.service", "alice")
> +      machine.wait_for_unit("monado.service", "alice")
> +
> +      machine.succeed("su -- alice -c env XDG_RUNTIME_DIR=${runtimePath} openxr_runtime_list")

This didn't work without `env XDG_RUNTIME_DIR=${runtimePath}`. I think because this is not a proper (login) session, it didn't pick up these env vars from presumably `pam_systemd`.
