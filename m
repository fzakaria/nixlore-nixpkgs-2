From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hydra: use runuser like hydra flake
Date: Mon, 18 Jul 2022 17:38:07 +0000
Message-ID: <180536.c1187898482@nixpkgs.nixlore.dev>
In-Reply-To: <180536@nixpkgs.nixlore.dev>
References: <180536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180536#issuecomment-1187898482
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken for me with runuser 2.37.4:

```
Jul 18 17:28:23 prod-vm-hydra-02 systemd[1]: Starting hydra-init.service...
Jul 18 17:28:23 prod-vm-hydra-02 hydra-init-pre-start[108517]: chown: warning: '.' should be ':': ‘hydra-queue-runner.hydra’
Jul 18 17:28:23 prod-vm-hydra-02 runuser[108518]: pam_unix(runuser:session): session opened for user postgres(uid=71) by (uid=0)
Jul 18 17:28:23 prod-vm-hydra-02 runuser[108518]: pam_unix(runuser:session): session closed for user postgres
Jul 18 17:28:23 prod-vm-hydra-02 hydra-init-pre-start[108521]: runuser: invalid option -- 'O'
Jul 18 17:28:23 prod-vm-hydra-02 hydra-init-pre-start[108521]: Try 'runuser --help' for more information.
Jul 18 17:28:23 prod-vm-hydra-02 systemd[1]: hydra-init.service: Control process exited, code=exited, status=1/FAILURE
Jul 18 17:28:23 prod-vm-hydra-02 systemd[1]: hydra-init.service: Failed with result 'exit-code'.
Jul 18 17:28:23 prod-vm-hydra-02 systemd[1]: Failed to start hydra-init.service.
warning: error(s) occurred while switching to the new configuration
```

Looks like it's missing a `--` to ensure that the `-O` flag is passed to the postgres command rather than to `runuser` itself.
