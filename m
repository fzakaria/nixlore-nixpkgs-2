From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.cntr: init
Date: Mon, 01 Mar 2021 16:51:40 +0000
Message-ID: <114241.rc584880430@nixpkgs.nixlore.dev>
In-Reply-To: <114241.rc582302511@nixpkgs.nixlore.dev>
References: <114241@nixpkgs.nixlore.dev> <114241.rc582302511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114241#discussion_r584880430
X-GitHub-Login: Mic92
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

That should do:

```suggestion
    machine.succeed("cntr attach -t docker nginx sh -- -c 'ip a' | grep -q 172.16.0.2") 
```
