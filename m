From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/portunus: use openldap compiled with libxcrypt-legacy
Date: Sun, 21 May 2023 18:18:12 +0000
Message-ID: <231502.rc1199807540@nixpkgs.nixlore.dev>
In-Reply-To: <231502.patch.00000006e981@nixpkgs.nixlore.dev>
References: <231502@nixpkgs.nixlore.dev> <231502.patch.00000006e981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231502#discussion_r1199807540
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/portunus.nix b/nixos/tests/portunus.nix
> @@ -0,0 +1,19 @@
> [...]
> +      enable = true;
> +      ldap.suffix = "dc=example,dc=org";
> +    };
> +  };
> +
> +  testScript = ''
> +    machine.wait_for_unit("portunus.service")
> +    # machine.wait_for_console_text("Editor is now accessible via")

drop the comment if it doesn't work
