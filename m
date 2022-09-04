From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnupg: void error messages when using nix remote builders
Date: Sun, 04 Sep 2022 11:24:02 +0000
Message-ID: <189711.rc962296576@nixpkgs.nixlore.dev>
In-Reply-To: <189711.patch.0d44562788af@nixpkgs.nixlore.dev>
References: <189711@nixpkgs.nixlore.dev> <189711.patch.0d44562788af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189711#discussion_r962296576
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
> @@ -135,7 +135,7 @@ in
>        # The SSH agent protocol doesn't have support for changing TTYs; however we
>        # can simulate this with the `exec` feature of openssh (see ssh_config(5))
>        # that hooks a command to the shell currently running the ssh program.
> -      Match host * exec "${cfg.package}/bin/gpg-connect-agent --quiet updatestartuptty /bye > /dev/null"
> +      Match host * exec "${cfg.package}/bin/gpg-connect-agent --quiet updatestartuptty /bye &>/dev/null"

I would use `>/dev/null 2>&1`, which is portable: I don't know which shell will ssh use to run `exec` commands.
