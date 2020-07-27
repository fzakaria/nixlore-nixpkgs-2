From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.taskserver: Port to python
Date: Mon, 27 Jul 2020 04:53:55 +0000
Message-ID: <93413.rc460645899@nixpkgs.nixlore.dev>
In-Reply-To: <93413.patch.6b1c347a85ac@nixpkgs.nixlore.dev>
References: <93413@nixpkgs.nixlore.dev> <93413.patch.6b1c347a85ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93413#discussion_r460645899
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/taskserver.nix b/nixos/tests/taskserver.nix
> @@ -105,187 +105,180 @@ in {
> [...]
> -        " --port=${portStr} server < /dev/null";
> -      return su $user, $cmd;
> -    }
> +    import re
> +
> +
> +    def su(user, cmd):
> +        esc = re.sub(r"'", "'\\${"'"}'", cmd)

wouldn't `shlex.quote` (https://docs.python.org/3/library/shlex.html#shlex.quote) be better suited and more general here?
