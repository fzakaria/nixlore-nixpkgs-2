From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.taskserver: Port to python
Date: Sat, 15 Aug 2020 23:59:40 +0000
Message-ID: <93413.rc471045861@nixpkgs.nixlore.dev>
In-Reply-To: <93413.patch.6b1c347a85ac@nixpkgs.nixlore.dev>
References: <93413@nixpkgs.nixlore.dev> <93413.patch.6b1c347a85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93413#discussion_r471045861
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -105,187 +105,178 @@ in {
> [...]
> +        return f"su - {user} -c {quote(cmd)}"
> +
> +
> +    def no_extra_init(client, org, user):
> +        pass
> +
> +
> +    def setup_clients_for(org, user, extra_init=no_extra_init):

Why not use `None` instead and call the function IFF `extra_init` is not `None`?
