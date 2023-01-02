From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: (fix) use runtimeShell to call updatestartuptty
Date: Mon, 02 Jan 2023 21:52:51 +0000
Message-ID: <207887.rc1060196803@nixpkgs.nixlore.dev>
In-Reply-To: <207887.rc1060192463@nixpkgs.nixlore.dev>
References: <207887@nixpkgs.nixlore.dev> <207887.rc1060192463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207887#discussion_r1060196803
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -135,7 +138,7 @@ in
>        # The SSH agent protocol doesn't have support for changing TTYs; however we
>        # can simulate this with the `exec` feature of openssh (see ssh_config(5))
>        # that hooks a command to the shell currently running the ssh program.
> -      Match host * exec "${cfg.package}/bin/gpg-connect-agent --quiet updatestartuptty /bye >/dev/null 2>&1"

Actually, I'm not sure if either works. Calling `exec bash '-c' 'echo hello'` seems to be causing nushell 0.73.0 to crash (which is probably a nushell bug).

Calling `exec bash -c 'echo hello'` results in

```
Error: nu::parser::unknown_flag (link)

  × The `exec` command doesn't have flag `-c`.
   ╭─[entry #11:1:1]
 1 │ exec bash -c 'echo hello'
   ·            ┬
   ·            ╰── unknown flag
   ╰────
  help: Available flags: --help(-h). Use `--help` for more information.
```
