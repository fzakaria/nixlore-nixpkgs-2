From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add -D flag to prevent forking into a separate process
Date: Sat, 05 Jun 2021 19:58:22 +0000
Message-ID: <122844.rc646029839@nixpkgs.nixlore.dev>
In-Reply-To: <122844.rc634687108@nixpkgs.nixlore.dev>
References: <122844@nixpkgs.nixlore.dev> <122844.rc634687108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122844#discussion_r646029839
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -432,6 +432,7 @@ in
>                { ExecStart =
>                    (optionalString cfg.startWhenNeeded "-") +
>                    "${cfgc.package}/bin/sshd " + (optionalString cfg.startWhenNeeded "-i ") +
> +                  "-D " +  # don't detach into a daemon process

Good question.

According to the manual[1], the Type option should be 'forking' for traditional unix daemons that fork and exit. However, the Type was already set to 'simple', that was confirmed as a small experiment shows that the `systemctl start sshd` hangs when type==forking. (even without the -D flag).

With type=simple, it works both with the -D and without.

However, specifying the -D (don't fork) flag makes it more compliant with the idea of Type=simple.

The -D also helps with alternative init systems, like my work with s6 [2].

1: https://www.freedesktop.org/software/systemd/man/systemd.service.html#Type=
2: https://sr.ht/~guido/nixos-init-freedom/
