From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/foliate: add ebook reader module
Date: Tue, 28 Jun 2022 08:49:14 +0000
Message-ID: <179387.rc908214204@nixpkgs.nixlore.dev>
In-Reply-To: <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
References: <179387@nixpkgs.nixlore.dev> <179387.patch.430f4a1931ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179387#discussion_r908214204
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/foliate.nix b/nixos/tests/foliate.nix
> @@ -0,0 +1,46 @@
> [...]
> +            system-db:ibus
> +        """)[1:], repr(content)
> +
> +    machine.copy_from_vm("/etc/dconf/db/foliate.d/00-nixos-settings")
> +    with open(machine.out_dir / "00-nixos-settings") as file:
> +        content = file.read()
> +        assert content == dedent("""
> +          [com/github/johnfactotum/Foliate]

Please don't assert that exact code from above. This just makes it that we need to update the test way more often and it is not a valuable test.
