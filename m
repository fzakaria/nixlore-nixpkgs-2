From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cntr: init
Date: Thu, 04 Mar 2021 10:59:48 +0000
Message-ID: <114241.rc587370046@nixpkgs.nixlore.dev>
In-Reply-To: <114241.rc582302511@nixpkgs.nixlore.dev>
References: <114241@nixpkgs.nixlore.dev> <114241.rc582302511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114241#discussion_r587370046
X-GitHub-Login: sorki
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

Added assert for output and switched to `curl localhost` as podman/docker use different subnets.
