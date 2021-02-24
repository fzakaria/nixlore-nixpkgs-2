From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cntr: init
Date: Wed, 24 Feb 2021 21:02:48 +0000
Message-ID: <114241.rc582302511@nixpkgs.nixlore.dev>
In-Reply-To: <114241.patch.b1672eee0cc0@nixpkgs.nixlore.dev>
References: <114241@nixpkgs.nixlore.dev> <114241.patch.b1672eee0cc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114241#discussion_r582302511
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cntr.nix b/nixos/tests/cntr.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  testScript = ''
> +    machine.start()
> +    machine.wait_for_unit("container@test.service")
> +    machine.wait_for_unit("docker-nginx.service")
> +    machine.succeed("cntr attach test sh -- -c 'ping -c5 172.16.0.1'")
> +    machine.succeed("cntr attach -t docker nginx sh -- -c 'ip a'")

I think it'd make sense to actually write an assertion against the output.
