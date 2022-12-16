From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Fri, 16 Dec 2022 03:01:53 +0000
Message-ID: <205712.rc1050327210@nixpkgs.nixlore.dev>
In-Reply-To: <205712.rc1047126705@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.rc1047126705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1050327210
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/atuin.nix b/nixos/tests/atuin.nix
> @@ -0,0 +1,38 @@
> [...]
> +    default.execute("mkdir -p ~/.config/atuin")
> +    default.execute("echo 'sync_address = \"http://localhost:${toString testPort}\"' > ~/.config/atuin/config.toml")
> +
> +    default.wait_for_unit("atuin.service")
> +    default.wait_for_open_port(${toString testPort})
> +
> +    default.succeed("${atuin}/bin/atuin register -u ${testUser} -p ${testPass} -e ${testEmail}")
> +    default.succeed("${atuin}/bin/atuin sync")

I really like this idea -- think I've implemented it here.
