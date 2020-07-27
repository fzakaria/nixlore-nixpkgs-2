From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.taskserver: Port to python
Date: Mon, 27 Jul 2020 04:55:36 +0000
Message-ID: <93413.rc460646337@nixpkgs.nixlore.dev>
In-Reply-To: <93413.patch.6b1c347a85ac@nixpkgs.nixlore.dev>
References: <93413@nixpkgs.nixlore.dev> <93413.patch.6b1c347a85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93413#discussion_r460646337
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -105,187 +105,180 @@ in {
> [...]
> +            with client.nested(f"initialize client for user {user}"):
> +                client.succeed(
> +                    su(user, f"rm -rf /home/{user}/.task"),
> +                    su(user, "task rc.confirmation=no config confirmation no"),
> +                )
> +
> +                exportinfo = server.succeed(f"nixos-taskserver user export {org} {user}")
> +                exportinfo = re.sub("'", "'\\'''", exportinfo)

this could either also use shlex.quote or be factored out into another helper function that is also used by `su(...)`
