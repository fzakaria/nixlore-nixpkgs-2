From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/honk: init
Date: Sun, 27 Aug 2023 17:08:04 +0000
Message-ID: <249765.rc1306695537@nixpkgs.nixlore.dev>
In-Reply-To: <249765.patch.48de649336a5@nixpkgs.nixlore.dev>
References: <249765@nixpkgs.nixlore.dev> <249765.patch.48de649336a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249765#discussion_r1306695537
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/honk.nix b/nixos/tests/honk.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("honk.service")
> +    machine.wait_for_open_port(8080)
> +
> +    machine.stop_job("honk")

`machine.wait_for_closed_port(8080)` ?
