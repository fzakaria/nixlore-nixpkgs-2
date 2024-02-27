From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 08:46:39 +0000
Message-ID: <200941.rc1503853941@nixpkgs.nixlore.dev>
In-Reply-To: <200941.patch.7c367b92b711@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.patch.7c367b92b711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1503853941
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-apps/keyoxide-web.nix b/nixos/tests/web-apps/keyoxide-web.nix
> @@ -0,0 +1,20 @@
> [...]
> +    };
> +  };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit('keyoxide-web')
> +    machine.wait_for_open_port(3000)
> +    machine.wait_until_succeeds('curl localhost:3000')

Maybe you can grep for a string in the returned website?
