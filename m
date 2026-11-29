From: "Horlacher" <Horlacher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xserver.enable` needs to be true for `programs.ssh.askPassword` to have an effect
Date: Sun, 29 Nov 2026 13:07:19 +0000
Message-ID: <139546.c7256304467@nixpkgs.nixlore.dev>
In-Reply-To: <139546@nixpkgs.nixlore.dev>
References: <139546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139546#issuecomment-7256304467
X-GitHub-Login: Horlacher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still reproducible on NixOS 26.05 (`5b31ff9`), Wayland/Plasma 6, `xserver.enable = false`:

- `SSH_ASKPASS=""` is exported in `/etc/set-environment` despite `programs.ssh.askPassword` being set — so `echo foo | ssh-keygen -Y sign ...` fails with `ssh_askpass: exec(): No such file or directory`.
- Cause as noted above: `lib.optionalString cfg.enableAskPassword cfg.askPassword` still produces `""` when the flag is false. Setting the variable to an empty string is worse than not setting it.
- With Plasma dropping X11, this is now the default experience on desktops, not an edge case.

Workaround: `programs.ssh.enableAskPassword = true;`
