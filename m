From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests/terminal-emulators: comply with mypy typecheck
Date: Mon, 13 Jun 2022 14:56:02 +0000
Message-ID: <177461.rc895822829@nixpkgs.nixlore.dev>
In-Reply-To: <177461.rc895447767@nixpkgs.nixlore.dev>
References: <177461@nixpkgs.nixlore.dev> <177461.rc895447767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177461#discussion_r895822829
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
> @@ -197,7 +197,8 @@ in mapAttrs (name: { pkg, executable ? name, cmd ? "SHELL=$command ${executable}
>  
>      with subtest("have the terminal display a colour"):
>          # We run this command in the background
> -        machine.shell.send(b"(run-in-this-term display-colour |& systemd-cat -t terminal) &\n")
> +        if machine.shell is not None:
> +            machine.shell.send(b"(run-in-this-term display-colour |& systemd-cat -t terminal) &\n")

Thanks, done.
