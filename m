From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Tue, 13 Dec 2022 13:01:40 +0000
Message-ID: <205712.rc1047126705@nixpkgs.nixlore.dev>
In-Reply-To: <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1047126705
X-GitHub-Login: RaitoBezarius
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

Do you think we can test if shell history is synchronized in a 2-node test?
