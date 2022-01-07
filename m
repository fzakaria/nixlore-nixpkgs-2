From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Fri, 07 Jan 2022 17:35:02 +0000
Message-ID: <153825.rc780419471@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.77b442226d3a@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.77b442226d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r780419471
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/teleport.nix b/nixos/tests/teleport.nix
> @@ -0,0 +1,86 @@
> [...]
> +    client.shutdown()
> +
> +    with subtest("teleport starts without the config"):
> +        standalone.wait_for_open_port("3025")
> +        standalone.wait_for_open_port("3080")
> +        standalone.wait_for_open_port("3022")
> +
> +    standalone.shutdown()

This test is fully disconnected from the "main" test, maybe it could be two seperate tests in the same file, this parallelizes better
