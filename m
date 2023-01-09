From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cachix-agent: disable restartIfChanged
Date: Mon, 09 Jan 2023 16:14:04 +0000
Message-ID: <209884.c1375888547@nixpkgs.nixlore.dev>
In-Reply-To: <209884@nixpkgs.nixlore.dev>
References: <209884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209884#issuecomment-1375888547
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure:

```
...
$ nix-env -p /nix/var/nix/profiles/system --set /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84
$ /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84/bin/switch-to-configuration switch
updating GRUB 2 menu...
stopping the following units: cachix-agent.service
activating the configuration...
[agenix] creating new generation in /run/agenix.d/1403
[agenix] decrypting secrets...
.....
[agenix] symlinking new secrets to /run/agenix (generation 1403)...
[agenix] removing old secrets (generation 1402)...
[agenix] chowning...
setting up /etc...
reloading user units for tobias...
setting up tmpfiles
reloading the following units: dbus.service
restarting the following units: home-manager-root.service, home-manager-tobias.service
starting the following units: cachix-agent.service
warning: the following units failed: cachix-agent.service

● cachix-agent.service - Cachix Deploy Agent
     Loaded: loaded (/etc/systemd/system/cachix-agent.service; enabled; preset: enabled)
     Active: activating (auto-restart) (Result: exit-code) since Mon 2023-01-09 14:41:00 CET; 1s ago
    Process: 3697360 ExecStart=/nix/store/al2zc3vqv0in7rlfcvrz8r1bljqg8rn1-cachix-1.2/bin/cachix deploy agent krypton (code=exited, status=1/FAILURE)
   Main PID: 3697360 (code=exited, status=1/FAILURE)
         IP: 312B in, 530B out
         IO: 1.0M read, 40.0K written
      Tasks: 11 (limit: 2298)
     Memory: 185.3M
        CPU: 128ms
     CGroup: /system.slice/cachix-agent.service
             ├─3696486 /nix/store/jimrkqdrsxwfsqbn4hzq2z2dv9xp3scp-cachix-1.1/bin/.cachix-deployment
             ├─3696586 /nix/store/ir8rqkxsqh0ar3avlvhs2crn0zx2d2mk-perl-5.36.0/bin/perl /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84/bin/switch-to-configuration switch
             ├─3697426 sh -c "/nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/bin/systemctl status --no-pager --full 'cachix-agent.service' >&2"
             └─3697427 /nix/store/sf1qmjj1im2xnmdvcpghq2h5b06z5rz2-systemd-251.7/bin/systemctl status --no-pager --full cachix-agent.service

Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Main process exited, code=exited, status=1/FAILURE
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Failed with result 'exit-code'.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Unit process 3696486 (.cachix-deploym) remains running after unit stopped.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Unit process 3696586 (perl) remains running after unit stopped.
Jan 09 14:41:00 krypton systemd[1]: cachix-agent.service: Unit process 3697358 (systemctl) remains running after unit stopped.
Failed to activate the deployment. The deployment failed with an unexpected error: Failed to run /nix/store/7rglx2n84867fbqx311igl62kl1xcpi9-nixos-system-krypton-22.11.20230108.8c54d84/bin/switch-to-configuration 4
```
