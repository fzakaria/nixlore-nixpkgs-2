From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Keyoxide web
Date: Tue, 27 Feb 2024 10:52:47 +0000
Message-ID: <200941.rc1504034229@nixpkgs.nixlore.dev>
In-Reply-To: <200941.rc1503853941@nixpkgs.nixlore.dev>
References: <200941@nixpkgs.nixlore.dev> <200941.rc1503853941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200941#discussion_r1504034229
X-GitHub-Login: jnsgruk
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

I think it's worth validating the output here indeed - if this is a "static" HTML page, then grepping should be fine. If there is a Javascript bundle rendering the page, you could use an approach like [this](https://github.com/NixOS/nixpkgs/blob/acad2ed503c1242ab05afa17f7dbd6aeed039d6d/nixos/tests/scrutiny.nix#L16) to check the page contents.
