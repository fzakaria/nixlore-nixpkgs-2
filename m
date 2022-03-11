From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add functions and documentation for escaping systemd Exec* directives
Date: Fri, 11 Mar 2022 23:46:32 +0000
Message-ID: <154113.rc825196355@nixpkgs.nixlore.dev>
In-Reply-To: <154113.rc825188766@nixpkgs.nixlore.dev>
References: <154113@nixpkgs.nixlore.dev> <154113.rc825188766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154113#discussion_r825196355
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-escaping.nix b/nixos/tests/systemd-escaping.nix
> @@ -0,0 +1,44 @@
> [...]
> +        '';
> +      };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("multi-user.target")
> +    machine.succeed("systemctl start echo.service")
> +    logs = machine.succeed("journalctl -u echo.service -o cat")

that sounds sensible. there's a slight catch that `toString` for floats produces six fractional digits where one might expect less, but that's easy enough to work around.
