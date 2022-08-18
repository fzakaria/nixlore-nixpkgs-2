From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Thu, 18 Aug 2022 07:42:17 +0000
Message-ID: <187026.rc948759851@nixpkgs.nixlore.dev>
In-Reply-To: <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r948759851
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/endlessh-go.nix b/nixos/tests/endlessh-go.nix
> @@ -0,0 +1,25 @@
> [...]
> +      };
> +    };
> +
> +    testScript = ''
> +      machine.start()
> +      machine.wait_for_unit("endlessh-go.service")
> +      machine.wait_until_succeeds("ss -ntl | grep -q 2222")
> +      machine.wait_until_succeeds("ss -ntl | grep -q 9229")

that's a good start. we'd try to use [specialisations](https://search.nixos.org/options?channel=unstable&show=specialisation&from=0&size=50&sort=relevance&type=packages&query=specialisation) to put multiple test configs into here. one that just checks whether the sockets answer anything useful (eg curl on the prometheus endpoint and `nc | dd bs=1 count=1` on the ssh endpoint), and another that does the same but with privileged ports. just to have a few basic checks that the module looks to be correct :)
