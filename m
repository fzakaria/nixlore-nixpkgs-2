From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logcheck: 1.3.23 -> 1.4.2
Date: Mon, 13 Mar 2023 17:07:48 +0000
Message-ID: <184322.c1466552781@nixpkgs.nixlore.dev>
In-Reply-To: <184322@nixpkgs.nixlore.dev>
References: <184322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184322#issuecomment-1466552781
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bluescreen303 Is this behavior intended?
> 
> ```
> [nix-shell:~/.cache/nixpkgs-review/pr-184322]$ ./results/logcheck/bin/logcheck
> mkdir: cannot create directory ‘/run/lock/logcheck’: Permission denied
> Can't exec "sendmail": No such file or directory at /nix/store/r71sdqsiyi9mdxyfl5yky3mri75dk8b5-perl5.36.0-mime-construct-1.11/bin/mime-construct line 559.
> mime-construct: can't run sendmail: No such file or directory
> Error closing sendmail: non-zero exit (2) at /nix/store/r71sdqsiyi9mdxyfl5yky3mri75dk8b5-perl5.36.0-mime-construct-1.11/bin/mime-construct line 571.
> ./results/logcheck/bin/logcheck: line 113: cd: /var/lib/logcheck: No such file or directory
> ```

`    echo "Or use sudo: sudo -u logcheck logcheck${@:+ $@}."` looks like its supposed to be run under its own user
