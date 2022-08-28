From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Sun, 28 Aug 2022 10:10:40 +0000
Message-ID: <187026.rc956702582@nixpkgs.nixlore.dev>
In-Reply-To: <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.patch.99dc9b9c164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r956702582
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/endlessh-go.nix b/nixos/tests/endlessh-go.nix
> @@ -0,0 +1,58 @@
> [...]
> +    start_all()
> +
> +    with subtest("Unprivileged"):
> +        activate_specialisation("unprivileged")
> +        server.wait_for_unit("endlessh-go.service")
> +        server.wait_for_open_port(2222)
> +        server.wait_for_open_port(9229)
> +        client.succeed("nc -z -v server 2222")

I wasn't able to use `dd` here because it hanged infinitely for some reason. Any suggestions on how to actually test out that garbage bytes are received would be very much appreciated.
