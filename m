From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 19:16:33 +0000
Message-ID: <153825.rc780474541@nixpkgs.nixlore.dev>
In-Reply-To: <153825.rc780420700@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.rc780420700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780474541
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
> @@ -0,0 +1,86 @@
> [...]
> +      services.teleport.enable = true;
> +    };
> +  };
> +
> +  testScript = ''
> +    with subtest("start client after server is inititalized and accepting connections"):
> +        server.wait_for_open_port("3025")
> +        client.wait_for_open_port("3022")

> Seems like you could boot these simultaneously, with `client.start()`
> 
> (that way you have both booting at the same time, which is a bit faster)

good one! I just realized that I can do `start_all()` to boot three VMs in parallel
