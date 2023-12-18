From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 20:11:17 +0000
Message-ID: <245005.rc1430601126@nixpkgs.nixlore.dev>
In-Reply-To: <245005.rc1430575722@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.rc1430575722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1430601126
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

Not sure. It runs forever if not otherwise killed. So not sure how to test if it succeeded
