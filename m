From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/endlessh-go: add module
Date: Sun, 28 Aug 2022 13:00:38 +0000
Message-ID: <187026.rc956725341@nixpkgs.nixlore.dev>
In-Reply-To: <187026.rc956702582@nixpkgs.nixlore.dev>
References: <187026@nixpkgs.nixlore.dev> <187026.rc956702582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187026#discussion_r956725341
X-GitHub-Login: pennae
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

```suggestion
        client.succeed("nc -dv server 2222 | dd bs=1 count=2")
```
seems to work, but apparently endlessh doesn't send only one byte per internval, so
```suggestion
        client.succeed("nc -dvW5 server 2222")
```
is probably better
